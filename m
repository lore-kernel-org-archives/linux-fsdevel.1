Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025589;
	b=29yUpiB5WsXlfNbzngxjc6gr1D+HgJA2j8MMHt+6W8mdbQdCO5w5aIlmmnNL6x29uC5k
	 smPQk5PN7UJSV4mbaouO+fFvF3gHRICUHt4R8yIyT0wXqOd6OUQ1sEcJOPheS0l3XrX6G
	 HB1IguJ7emoYFUyQAD4gZvnDKgUy+lCjPa9KLpOIyPWYSo+eqx26CQHT0LzWkqwqvjOQu
	 RG5NPBErqC9yQjac4HBSpDd6YeheLMNIZYOaVeZUsuDWJsXP9WDGgZLXrGHrdLTBYAjos
	 pZ5DSVozNlbfvnr7N+33GJzIInYavLXaufleX0UneKmvNXUyWypT9RgzalQEL3Zvvrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
	b=4qkunlvF+AJiyTiuIX79rdM5xVHW6bpkaMJoKD2nDeE7vQkq6PoChne7NwqitEcAxFkK
	 OxvQYsFcjuXvSPFwd1YGJRSlkN6yEh5XI5N7UjIDsz4vdogZv6bH1GjkCddOr28buZAK4
	 lzFYyr0XQBhY/InnYAPH3CLGRTshn3XqX9UTsGt3FWpqx8UI6usRs1c0VUvN7cavOIo1u
	 rS/hldrGx8opEvd+mBxfRoeupy+rmCu/bt53HCKUUlSKz8TLujZQnlExKrFpSAq65Nuqt
	 iWlPhVLuOMHDTGy5GNcasgtrp7xq3KF8LjGO2TgMFd3kwL0EdL5hkaQHs3RPS9YkQAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfxWQtoM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2721606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2721606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfxWQtoM
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e4bd7fb1eso2309736b6e.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025588; cv=none;
        d=google.com; s=arc-20260327;
        b=kmY77ZxEcuGV+F7Cycc+B7Wsvt3IaEhnY7Cu2YyqyUTyf0VaJKGQvfJkZUkBTZxPxX
         1aEw4/xPWOppxyMb1cdtXPzK2jvax0CQxQ1jOQYFBcEFfGloPtrxOccG/YRVoU7XmBdi
         tpxMe7UX/rQ8w+g7Glgxidh/3kgJY1HSKZ94GfFwu73gbCm7iUWztYqiajJI+xOaS+J7
         lR3C7+WIly5c6tJRe03jeFw41SLf7ujSPEL28xPMOwmV9f50LJZWzdMAjxJ1L3yESDVs
         zRv4mhUxIxs//US/VzgRVbOuofDxhlpLVRQmvPCJNGTFZcUtVx/LZIPrBl/F4rjZbeKk
         GNtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        fh=w+/oWN+P7qJl8koyfQesdDFjwPYPugL5Bx+xWAElOgo=;
        b=ZmU2RKAJQ3EgFisRAeqtbLHPLc1vWU7lFFxArhxvZ3UjaecJEU9tq+A9PsuKcY5sFo
         2Vxjjry5M+TumYBd+s4IbhDliWkr+YByiiHnnviXrh6I1vuyqCWylD+V7MkI4s5TUGgG
         JM2tLb4j4P3slMDeXx22ky+4hYFTRma8QsuxmbThdNI+Q1xvhFdWTql0YK85Wdv/KXN7
         xl1gWWlnpu+vttf4GHsTQAmt3LYcCqIPLYf/ikCjbKzp7vheNEHyBgBRZstMZv7jvCUk
         drP/QXBIyLWZt0YoRRa1wNU909EH2Qx9+ajdOS296MPHEU+i0I1YdiThM07nDMwSDnHP
         SMzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025588; x=1796630388; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        b=FfxWQtoM4am96rIJLzoXRXk+Anb3sKkSeHdHDOKGTQvz4wPxm8C8qPkYU5sPVuYpR8
         Q4P6g4gP2JgPYP0ABByhjLyVe2bHH7Lmr+nKrFDyUo/gn3ZpCj5x6TBUboOt1KWYaG/r
         WuEztdIuKNq+8ExL/3OsAyVwnH7GrJkBSLaoT5NE03xr+1+k0uyhXWhdZbWhgiilL3q9
         kwBybZtYPZ6AwqlS82lQJKV90TaJlRwTNEq3m786nRjKylkycGAv4N7jtGlT4fPBEoA0
         KbcFQlQdxfCCW8SzBmcdEmBU+8surgoPLW5tbl941OCo4d+VF1xVUAWSKi0HOAlkjdHu
         hEBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025588; x=1796630388;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CIHn442ZSbMLhWfN8MFCE7SxSG5L/4GiCbfkPZ6NSak=;
        b=ucm+SIWakbd14+Puj2Ox9A6Q0njUqLGXs+Mwuq3FKyz3GGcdYtiEvjatft2fyPNk6/
         +FFZL3Z2oaewusmRsVDXIx51iFsoXPd4W4l7hDpzVpZpOq9e+0u7SyzVmYaJTOOXcMuO
         1IojfJ/uQMXWrlfojA9Fo17hiLMpnHhvfyz0mXSxrRggoUPGY+r3LwZNqX40gJc35rjA
         YgbcwGVpUgBz1gPnNb4D/W8kgwt9QUN0BPn0kX1ZmpUNt61UL+ym1Fv4il2wLZv3J7Bd
         NZrjoKHgQFW8GidegUv9x2ML/0G9Pr0u9KwEqQdyBFM70j6wigfBFSfLPumK1KknwyLi
         ypew==
X-Gm-Message-State: APuU4Z+1NrkW/oHjddo3qFiWC7PoQLR4qMmGwKO0LshjTFrLXPo5wFsX
	RhfTBxSqcR0Ctj3Yz5M7xyMRJEMXg11j5iggSxf8RAv/g04P+ugrzya6afVwojAjiMulAd4fyp2
	fyDrAAPryG8gwZQdw9gNWqRr1KckTsgI=
X-Gm-Gg: AZFdTZfvvFKx9Z7MVBAAqcmMDzoAC2nMNuMzyw9rj0WenLZ9eO7bvBWGzui8lobimDN
	Q5U2LhGg2MJN63t+AapGPoiki/Oi7JYn9iSdV7tOLzt6dGoIDYMXbpJwv3Aca3EwmJi+BtFKMM6
	O7NBrBw117EuloEJga+H+f90GdixbxS18HCGxDEUC0pE/bsvkDS0y66GMvxyJve3RutCnwrxeFZ
	fwwjzqiWjeO4W+3JdakMDbbaZGS6U0sGBmIwjG4K5ruV2c9Na/Pj4Q+V9Ev5rkXrzCjhe+B6s9w
	tB26In7JAjmqLLn7p9n4fe+SLYGl3WHGEem9WzBspE8OEeiT8H/8LddWZ/dByQ640v+xTY/Oxkj
	8HHn8NlvLK4ErRp7Yz1lXqtZKCNkdSWcB/5b9y6SaNDnD83iIzEy3Q1tVM9vHioRw7IXm
X-Received: by 2002:a05:6808:67c7:b0:4f5:98d:d1ae with SMTP id
 5614622812f47-57a0bb8d52cmr32417674b6e.55.1796025587750; Sun, 29 Nov 2026
 23:59:47 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:59:13 +0800
X-Gm-Features: Aa3M54qfgxIKouqnt6J1WbHdos4l9NDQxgHQQRxA-GXTYk6t7G8LtnwnkubIWWY
Message-ID: <CA+_=DuRN7a5WjfXn68wqSp7fmjboaXPs+ozo45-jCDrs9fi1wQ@mail.gmail.com>
Subject: [PATCH] fs: report metadata writeback errors on later fsync
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

__writeback_single_inode() clears I_METADATA_WRITEBACK before calling
->sync_inode_metadata(), and does not restore it when the callback
fails.  The inode's I_DIRTY bits were already cleared in the same
writeback pass.  For ext2, the failed inode-table buffer has also lost
its dirty bit before the write is submitted.  A later fsync() on an
independently opened file descriptor therefore sees no dirty state, no
I_METADATA_WRITEBACK and no file-mapping error, and returns success
even though the metadata change (fchmod) was never persisted.  A
subsequent clean unmount and remount shows the old mode.

The PoC uses QEMU's blkdebug driver to fail the first write_aio to the
inode-table sector of an ext2 or no-journal ext4 image.  It compares
the first and second fsync on the same fd, an fsync on an independent
pre-opened fd, syncfs, and the on-disk mode after dropping the block
device cache and remounting.  The no-fault control persists the mode.
This is a durability correctness bug, not memory corruption or
privilege escalation.

Restore I_METADATA_WRITEBACK when the callback fails and record the
error in the file mapping with mapping_set_error().  The restored flag
makes later data-integrity fsyncs retry and re-report the failure; the
mapping error makes it visible to independent file descriptors through
file_check_and_advance_wb_err() and to syncfs() through the superblock
error.  This does not make the failed metadata write succeed; it turns
a false success into a reported EIO.


HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/kernel-config.txt
PoC source (save as poc_init.c):
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/poc.c
Fault harness (save as run.sh):
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/run.sh
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/a863cdcd092e9c40690a9f70a91c2216/raw/5b87bdbe82f974517847aa451f67c890c69d233c/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

The harness creates the ext2 and no-journal ext4 images, computes the
inode-table sector with mke2fs and debugfs, and runs QEMU with a
blkdebug write_aio fault on that sector.  Put the files in the layout
the harness expects and run it:

    mkdir -p repro poc artifacts
    cp run.sh repro/run.sh
    cp poc.c poc/poc_init.c
    CODE_REPAIR_SOURCE="$PWD/build" \
    CODE_REPAIR_ARTIFACT_DIR="$PWD/artifacts" \
        sh repro/run.sh

The harness needs qemu-system-x86_64, mke2fs and debugfs.  It runs
meta, meta_b, meta4, meta4_b, the no-fault controls, and a data-error
control.

On the unmodified ext2 image the first fsync returned EIO, the second
fsync and an independent fd's fsync returned 0, syncfs returned EIO,
and the remounted mode was 0644.

With this patch the second fsync,
the independent fd's fsync and syncfs all return EIO; the remounted
mode remains 0644 because the failed write was not retried
successfully, but the failure is no longer reported as success.  The
no-fault ext2/ext4 controls persist 0601, and the data-error control
still reports EIO on the independent fd.


Fixes: c474bc56b6d1 ("fs: Provide way for filesystem to wait for
metadata writeback")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted; the metadata fault cases report EIO on all later
fsync/syncfs paths, and the no-fault and data-error controls pass.

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a..6e62c955a 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -1886,6 +1886,10 @@ __writeback_single_inode(struct inode *inode,
struct writeback_control *wbc)
  inode_state_clear(inode, I_METADATA_WRITEBACK);
  spin_unlock(&inode->i_lock);
  err = inode->i_sb->s_op->sync_inode_metadata(inode, wbc);
+ if (err) {
+ set_inode_metadata_writeback(inode);
+ mapping_set_error(mapping, err);
+ }
  if (ret == 0)
  ret = err;
  }

Thanks,

Forest Huang

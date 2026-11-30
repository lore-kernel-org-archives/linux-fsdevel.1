Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024856;
	b=mC+YWEIUzfu0oCV/2hsL3SQvu7Jckx/WRImnq+omhTFMww+Q4JyKVsrr6a8pdqK6Hy6n
	 bzLAiwH31fFt8c2kzPhUU2uxrK7PjlwJ4SS8mhBqIbnnV8WEcmVf2Yop88tr7rntwYJVJ
	 rtZVnuxjJcFKkuxs02BfAxmP+nCKQzQtwdjJG9+ckSSoIg7x5B0JFln0xdhvIiMG0Oxdy
	 lIMlHLrQDX4iGz7iMgnGCpS3jLtp/YekSSsxy5GOoxGklP+GZj88NT0ouJw56ZQpprKel
	 Iqdv+HsIjNTI6Yz7J4YGOMEKuQNG/WRcxmHxBXF+OcrmJ1LXSQcOlyvl94TixH+bCJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=1flkrq4et9lyeX7jf21imbjpt7LViw+hdO3fVIwQ4ZY=;
	b=xJle1bXQGc2N5VUXA2JS2dIeHeGMxLnifckBkjHomrd+3QcfrmkxLRVAfWsmpA4lpp4k
	 LwVFbFFcAMcZXOpPGXmeVekkrI0tvQu7mnvxjlxiF1gSA6ww7IM3RFMS7sDJNjJboxWXl
	 VGfBEo8t0WBJVitVhbuID5TGB9R4M00GVkRuIR5LlP7moXD6RMje2FDKIg9ZwGAo5uToW
	 6l4yn/N5by7EYxgn8YRXOdEFUzfopritl6BuaLOqwM1DUuhTYaBpdwLJ3s8Fr/5gq8jUX
	 nNijm5jlRI6khWSpmG/JAb4VfxX3o4yC0L92Jv7FFjr7HXLSRczwcotk3LRhgzeKe6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1nlPPfI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A7E606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1nlPPfI
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad047710aso6361168eaf.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:47:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796024855; cv=none;
        d=google.com; s=arc-20260327;
        b=c9pUnaip9fOA45JHzvwCGeIL+KK1BQz0MrsVFSs0UZfHP9Nsc3jW5cZuWSyFGLDAZ5
         b6CDY436kzcyon2nBCdLkMqvgxY855PPizOWgu9R2YPQSYIdtuzB8TlC/EQop0HvoJsR
         tR42E0RjTFqqL4xCnQHrYr7gup7LX3ciB/abutGKQzz0xrqjvYuVlPUJ1clgwM9Ckglj
         qKa+cm+3UcBd4y0JUkd5AaPv17Zp+HqkLUyENKlVfpF7LMfv4KgivJTf61kX8/vvQDWd
         MPWayy6eNRUaVETSGaRqgOfJY8veG2FiHtYrS4HoztkB/oZQNmarsNu2FT/DT19B/G9P
         oJOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1flkrq4et9lyeX7jf21imbjpt7LViw+hdO3fVIwQ4ZY=;
        fh=w+9cldnM+qGe5JpvMYDF8pTSyDOAnbobSV82qnSPAfQ=;
        b=HvFKsFe5ZWizakIbsAncq1zc1Rchh78HGEjvqtj61S8n+L/vYCorKAuo7CUxrO66ra
         KTPcZgmOHg3gOAGYz2uq71VttI36EyfP2exCf5I1m9wpYW6Oo0ibf2efoxU+d/K0yQlZ
         AfF1x0lzT5RnHTqdQgYrCWtMo4OFDMNfL84JKFe0l86bIJ2UJo5bRPXJIDEt2oA/14fc
         00v8234MVE0lLGgToTYrZEa3hjRN6Z3FUMs/+QqqsXMilRN0X6Vvn1aK4xwH9tT+aPWN
         VWDzc+iUI5hI1VrJOFKLJez2M/yfZjNI6KKlZ8t8QAZ7FR+iiWuTPsg7cJ1PovH2sWmD
         dYsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024855; x=1796629655; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1flkrq4et9lyeX7jf21imbjpt7LViw+hdO3fVIwQ4ZY=;
        b=M1nlPPfI7A5nhgUrcRKlTH36//6qWLm+EuMOxvAjufDGbkpBAi6YoCn+LHh8rKqXD4
         uMReWKFRjsfuN/2lS9dk9Yh452iBKwcGSnbRu+R4iFRxumZLw/EiV79EfbXRHbLElVyK
         l/14wBNPqVpfdMTt4pGrvBc61+5Ud6Yd+dvU8wKvLrPR1Qw7/npsodc/bXnkC0paDwzv
         JwKNNQEGuI6N7DfzYGZNCzjXSYEKHRrX5hbzjFVo26E8S6Rcqaj0ZmTnY3ECZLugns1c
         iAXENuDdlA1Yu9RyXx1jucekiUaDCAC00V1Oia/i8dbMPRiLU4DtOU1TF4ADDfnWZXQI
         CYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024855; x=1796629655;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1flkrq4et9lyeX7jf21imbjpt7LViw+hdO3fVIwQ4ZY=;
        b=DXjEIs2kg4/nktFTWn2H35pidNFQnI4Av0YIRLmwxXYLIaVx7ny2WHvI4MZAj9y4NX
         H78ivRu48nHpylxdK0+zz0EEOvKPUnbnRLEYQFBZqRBe2oHsjAO1t4MSNv1gzIGBdJjo
         33HW550zwC3KkXcCJrhcHPDLLgLzTO1T9eCpzONfo4e+cgaDWI7hJSlyZ9vEeY2mpf2o
         miBvCpkNs71tjBrO48mNql6Ap/AGsSGmj/7l/ZPaLANAenK8H/rNveCOIbAzc4jkcBGr
         ilnO/jUAI23Chug8A5I+o3OQxp9+YavCraAOpJYBreLkH9O8v/qPDkoHgL3CqQhPIRQu
         SoxQ==
X-Gm-Message-State: APuU4Z/xQoiFYjWKx73kJevpvbvHz2KEmzj1SYXPI0BC7wNSqAV2J6Qw
	+LdPw3r/dDQKdCOlO9RthlikwrYY46/eodBPUFfvGM0lYQMgGz4ydMQs7clltb3AIgjXcV58jfM
	SY5fy4pzzyjPFGXmCX3JH2PoqrANAcsY=
X-Gm-Gg: AZFdTZctBmpEo9NEscPeKY7c6eCCYpjZvLKGXhflAw/Nt7IPmo0u6chu6Z1mKktlrw9
	aHKkdVIMqkFm3hv1Lkp1vsAPHWti8h9qa1PlqkhUOp/Q2mXPsLigX0cP6hOZBXvpjCNqm0l+wX1
	7ZXBPYhprbo27ClPFvaxBxiaQpkLgv8vKf6EPYKMyIZafvihjmnZGasYkDO5TPZgTYG3Um25ar0
	ahxSJLFS9BQYYcdkKFrChqPMopLy/H3MJcx+FwknkSCpDjkRrx/+Kz7qiMc9k3OVHNihoEy6QZb
	17ke3mciVt94JGGMVFINib+WoP4oVdhsoC/qwd01lUTXvHj4/ZaQk/Q9hE1sE/Py6r8c3dZE+xq
	Aj18Y8Ax/8sLUwMP26r7f8juWJjNZxlTEFuRxZaR5sysLB9anbF65NNtY5vkIX/aBSM3h
X-Received: by 2002:a05:6820:338c:10b0:71a:e4a8:beaa with SMTP id
 006d021491bc7-71b395d8614mr20437837eaf.77.1796024854672; Sun, 29 Nov 2026
 23:47:34 -0800 (PST)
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
Date: Mon, 30 Nov 2026 15:47:02 +0800
X-Gm-Features: Aa3M54p6X3UaOJMQZGLC7q9qn3p_QcVKE_hRiN9Szhyjm-crIFdZstocAyFArTg
Message-ID: <CA+_=DuQ1TnUum1jwK-WTOekUc+hxDDetOrjRGSpGSZrbsRbW3g@mail.gmail.com>
Subject: [PATCH] affs: bound directory hash-chain walks
To: David Sterba <dsterba@suse.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

affs_find_entry() follows the on-disk hash_chain field in an unbounded
for (;;) loop.  A crafted AFFS image whose bucket entry points at a
header block with hash_chain equal to its own block number makes a
lookup of an absent name repeat forever in kernel mode.  The task
stays in state R and consumes CPU; the loop holds the directory
i_hash_lock, so a second lookup of the same name blocks behind it.
The test config has CONFIG_SOFTLOCKUP_DETECTOR disabled, so watchdog
escalation was not tested.

The trigger is a crafted 64 KiB AFFS image mounted read-only; stat()
of an absent name enters the loop.  A close control with
hash_chain == 0 returns ENOENT immediately, and a matching-name image
resolves the entry.  Mounting the image requires the privilege to
mount a filesystem; this is a local denial of service, not privilege
escalation or memory corruption.

The same unbounded hash-chain walk exists in affs_insert_hash(),
affs_remove_hash(), and the chain loop in affs_readdir().  This patch
bounds all four hash-chain walkers.

A valid AFFS hash chain is acyclic and uses distinct blocks in the
s_partition_size - s_reserved range, and the directory header block
cannot be a node in its own chain.  A walk that visits that many nodes
is therefore corrupt.  affs_hash_chain_max() returns that bound; each
walker returns -EIO when the bound is exhausted.  affs_find_entry()
keeps the existing NULL/ENOENT result for an empty bucket, and
affs_readdir() keeps the remaining count in struct affs_dir_data so it
survives across calls.


HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/3e8e00523f1bf2658cbf06ff51a3952d/raw/e74177a1c18e952a00900a1e2ea55e9b1ec92fe0/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/3e8e00523f1bf2658cbf06ff51a3952d/raw/e74177a1c18e952a00900a1e2ea55e9b1ec92fe0/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/3e8e00523f1bf2658cbf06ff51a3952d/raw/e74177a1c18e952a00900a1e2ea55e9b1ec92fe0/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/3e8e00523f1bf2658cbf06ff51a3952d/raw/e74177a1c18e952a00900a1e2ea55e9b1ec92fe0/init.c
Lookup-bound fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/3e8e00523f1bf2658cbf06ff51a3952d/raw/e74177a1c18e952a00900a1e2ea55e9b1ec92fe0/fixed-console-output.txt

To reproduce, build the test kernel from the commit above with the
attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the PID 1 wrapper, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -Werror -o affs-poc poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/dev rootfs/proc rootfs/tmp rootfs/mnt/affs
    cp affs-poc init rootfs/
    chmod 0755 rootfs/init rootfs/affs-poc
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -machine q35 -cpu max -smp 2 -m 2048 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0 loglevel=7 rdinit=/init panic=1 oops=panic' \
        -nographic -no-reboot -monitor none -display none

The PoC creates the image in guest RAM and mounts it through
/dev/loop0.  The default run is the cyclic lookup.  For the close
controls, add an empty /mode-terminate or /mode-match file to the
initramfs root before packing it.

On the unmodified kernel the positive run stayed in state R with stime
growing from 100 to 302 to 605 ticks; SIGKILL did not stop the lookup,
and the SysRq NMI backtrace shows affs_lookup.

With this patch thensame cyclic image returned: the lookup child was a
zombie with stime
unchanged (POSITIVE_FAIL), and the terminating and matching-name
controls passed (CONTROL_PASS and MATCH_PASS).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; the cyclic image returned and the terminating
and matching-name controls passed.  The insert/remove/readdir paths
were similar and thus not separately exercised.

diff --git a/fs/affs/affs.h b/fs/affs/affs.h
index 64c5bae92..8662f9a07 100644
--- a/fs/affs/affs.h
+++ b/fs/affs/affs.h
@@ -225,6 +225,16 @@ static inline bool affs_validblock(struct
super_block *sb, int block)
        block < AFFS_SB(sb)->s_partition_size);
 }

+/*
+ * A valid directory hash chain is acyclic and uses distinct blocks in the
+ * s_partition_size - s_reserved range, so a chain that visits this many
+ * nodes is corrupt.
+ */
+static inline int affs_hash_chain_max(struct super_block *sb)
+{
+ return AFFS_SB(sb)->s_partition_size - AFFS_SB(sb)->s_reserved;
+}
+
 static inline struct buffer_head *
 affs_bread(struct super_block *sb, int block)
 {
diff --git a/fs/affs/amigaffs.c b/fs/affs/amigaffs.c
index affa20d2b..e4f0dc6f8 100644
--- a/fs/affs/amigaffs.c
+++ b/fs/affs/amigaffs.c
@@ -29,6 +29,7 @@ affs_insert_hash(struct inode *dir, struct buffer_head *bh)
  struct buffer_head *dir_bh;
  u32 ino, hash_ino;
  int offset;
+ int limit;

  ino = bh->b_blocknr;
  offset = affs_hash_name(sb, AFFS_TAIL(sb, bh)->name + 1,
AFFS_TAIL(sb, bh)->name[0]);
@@ -40,7 +41,12 @@ affs_insert_hash(struct inode *dir, struct buffer_head *bh)
  return -EIO;

  hash_ino = be32_to_cpu(AFFS_HEAD(dir_bh)->table[offset]);
+ limit = affs_hash_chain_max(sb);
  while (hash_ino) {
+ if (--limit <= 0) {
+ affs_brelse(dir_bh);
+ return -EIO;
+ }
  affs_brelse(dir_bh);
  dir_bh = affs_bread(sb, hash_ino);
  if (!dir_bh)
@@ -79,6 +85,7 @@ affs_remove_hash(struct inode *dir, struct
buffer_head *rem_bh)
  u32 rem_ino, hash_ino;
  __be32 ino;
  int offset, retval;
+ int limit;

  sb = dir->i_sb;
  rem_ino = rem_bh->b_blocknr;
@@ -92,6 +99,7 @@ affs_remove_hash(struct inode *dir, struct
buffer_head *rem_bh)

  retval = -ENOENT;
  hash_ino = be32_to_cpu(AFFS_HEAD(bh)->table[offset]);
+ limit = affs_hash_chain_max(sb);
  while (hash_ino) {
  if (hash_ino == rem_ino) {
  ino = AFFS_TAIL(sb, rem_bh)->hash_chain;
@@ -105,6 +113,10 @@ affs_remove_hash(struct inode *dir, struct
buffer_head *rem_bh)
  retval = 0;
  break;
  }
+ if (--limit <= 0) {
+ affs_brelse(bh);
+ return -EIO;
+ }
  affs_brelse(bh);
  bh = affs_bread(sb, hash_ino);
  if (!bh)
diff --git a/fs/affs/dir.c b/fs/affs/dir.c
index d2b897ebb..bee86528e 100644
--- a/fs/affs/dir.c
+++ b/fs/affs/dir.c
@@ -21,6 +21,7 @@
 struct affs_dir_data {
  unsigned long ino;
  u64 cookie;
+ int chain_remaining;
 };

 static int affs_readdir(struct file *, struct dir_context *);
@@ -89,6 +90,7 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  int chain_pos;
  u32 ino;
  int error = 0;
+ int limit;

  pr_debug("%s(ino=%llu,f_pos=%llx)\n", __func__, inode->i_ino, ctx->pos);

@@ -99,6 +101,7 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  }

  affs_lock_dir(inode);
+ limit = affs_hash_chain_max(sb);
  chain_pos = (ctx->pos - 2) & 0xffff;
  hash_pos  = (ctx->pos - 2) >> 16;
  if (chain_pos == 0xffff) {
@@ -123,7 +126,15 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  goto done;

  ino = be32_to_cpu(AFFS_HEAD(dir_bh)->table[hash_pos]);
+ data->chain_remaining = limit;
  for (i = 0; ino && i < chain_pos; i++) {
+ if (data->chain_remaining <= 0) {
+ affs_error(sb, "readdir",
+   "hash chain cycle in directory %llu",
+   inode->i_ino);
+ error = -EIO;
+ goto out_brelse_dir;
+ }
  fh_bh = affs_bread(sb, ino);
  if (!fh_bh) {
  affs_error(sb, "readdir","Cannot read block %d", i);
@@ -133,6 +144,7 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  ino = be32_to_cpu(AFFS_TAIL(sb, fh_bh)->hash_chain);
  affs_brelse(fh_bh);
  fh_bh = NULL;
+ data->chain_remaining--;
  }
  if (ino)
  goto inside;
@@ -143,8 +155,16 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  if (!ino)
  continue;
  ctx->pos = (hash_pos << 16) + 2;
+ data->chain_remaining = limit;
 inside:
  do {
+ if (data->chain_remaining <= 0) {
+ affs_error(sb, "readdir",
+   "hash chain cycle in directory %llu",
+   inode->i_ino);
+ error = -EIO;
+ goto out_brelse_dir;
+ }
  fh_bh = affs_bread(sb, ino);
  if (!fh_bh) {
  affs_error(sb, "readdir",
@@ -164,6 +184,7 @@ affs_readdir(struct file *file, struct dir_context *ctx)
  ino = be32_to_cpu(AFFS_TAIL(sb, fh_bh)->hash_chain);
  affs_brelse(fh_bh);
  fh_bh = NULL;
+ data->chain_remaining--;
  } while (ino);
  }
 done:
diff --git a/fs/affs/namei.c b/fs/affs/namei.c
index 2e32899a3..cea5ce2fa 100644
--- a/fs/affs/namei.c
+++ b/fs/affs/namei.c
@@ -173,6 +173,7 @@ affs_find_entry(struct inode *dir, struct dentry *dentry)
  struct buffer_head *bh;
  toupper_t fn = affs_get_toupper(sb);
  u32 key;
+ int limit;

  pr_debug("%s(\"%pd\")\n", __func__, dentry);

@@ -181,11 +182,14 @@ affs_find_entry(struct inode *dir, struct dentry *dentry)
  return ERR_PTR(-EIO);

  key = be32_to_cpu(AFFS_HEAD(bh)->table[affs_hash_name(sb,
dentry->d_name.name, dentry->d_name.len)]);
+ limit = affs_hash_chain_max(sb);

- for (;;) {
+ while (key) {
+ if (--limit <= 0) {
+ affs_brelse(bh);
+ return ERR_PTR(-EIO);
+ }
  affs_brelse(bh);
- if (key == 0)
- return NULL;
  bh = affs_bread(sb, key);
  if (!bh)
  return ERR_PTR(-EIO);
@@ -193,6 +197,8 @@ affs_find_entry(struct inode *dir, struct dentry *dentry)
  return bh;
  key = be32_to_cpu(AFFS_TAIL(sb, bh)->hash_chain);
  }
+ affs_brelse(bh);
+ return NULL;
 }

 struct dentry *

Thanks,

Forest Huang

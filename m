Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025159;
	b=kjRZ//hpglZJYvsSMqQF1iJOCoLNwxCa2MYD9V/uSK9hhZszg4yW9BBEaBaHTD1yuuyU
	 Kz5Atof4e1e1tVThR4LgPxxWnIcevtRRYnwhGotWMt0LDiWpZ6wWAB4gPdVa3ySZD8tQH
	 wceEQVh9bRgE9A9oWpvzZQ67gm05AxWQDbNQQS1LS7n47+rL/OG06H4FJmUTUYItX84jj
	 jd2rz5YptzoxzGInZZfLXX1RBYiiLDUUkdZq5eysEhr9LhzbaViwFPMqX3TsJgu2iGZiL
	 izkiN9LTanWU1t/dVryQiKWF6McDVObyFfaHCUb7aMBUR6nR+oqz7VGQre3vjNR5Snw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
	b=lBcVetavO134azMT3lXVLNiNgxzAeHv23TnCoTUW23scHbIpMbmaF9nedLs9FecVjy4G
	 YkR1zjWz13eA+erVdndF2nhZ1vqL1RkW7zZqwOB+Q/fQFc38rLYrGCTQcPFV8lmQl2upN
	 vIlr5GmxI2rcXgqs2vmADRAp9ptT1IOtRLCWOb8aj6z+fd+HlpZ8jboaPFQrHox4el6q5
	 1gdP+itr5CSGHc0VzPi11hiu4J9Cfqe593GjcmCHE4ImGCw1JLNOdmHUrSTtUOzcHYlnJ
	 2k3D7ap1azHzoBWaVb4/weK+0wUDToXUvGLqUJI4fn8A84Nd1o0i4I+4/K8oNcegCsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDD5xiJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ED9606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ED9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDD5xiJ7
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ae5389c00so6390054eaf.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:52:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025158; cv=none;
        d=google.com; s=arc-20260327;
        b=NLHP75/5pLw26b0runxJLRmu49tZULABREEBb0dnNUqTV8zzsUnJUQgdzVg4jbCIVu
         8fZ/ZeBwKkhbB2lkXavFP4koEG2COYBe2oV8eiWn6Fz3ZLTcVcCYAOOo+NXN+Q8hc3qb
         kD/LN5SuiBTtyXqO4M7rb0G4FM4MUC9oDqt79Y5mwDZk4num81xKNgWnMxTVcVPh7JOD
         zUGLEK5jhY3f1Lt/t9173DIeDEOnuqAx7u5Sdai4m5NpvrwEZoxweouv4i9SbDidbBls
         flw8L8Z2vpkivf5jHTpgPCLQ86mE2fMBV/LyMvfAFtGsrTl3nMOohb8CT9GvQZMOIi08
         CYFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        fh=59P2AMl8vD8mKCwgZNSGKarjUcaxuuxp+zxJSe4Xkx0=;
        b=p9oAnqefiqHy9gRYohdDm4eBfOWTHfsYyRYa0NIqTh0k7Tc+C81bE82v0+MfqidY7P
         WBfkP+6zbb+oKCxGDfm+KUYdky7qXoVA7xacL54vn1GvIwSUbV3HeaLyWJGHVrnx5z29
         Ga+oiCE9tAi0ktwoBQ+cG/2hM5ju+78kagig6CBll/lh0sV4NVeLZEe6cXBW/ivvhc9M
         9UHJmHwC8rEBrWvIRdh23RE5umejK0w8cNfovqzwK7z3RVzffCmYGeMitOjcttuWfTnB
         50VfE/miNiqjbhWCls18xsyYKJEwB77QQtpdU/CBCuczHo0Q3BIj1ipRXlaTqpRkry1g
         LwAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025158; x=1796629958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        b=gDD5xiJ7yoo0utmfQof01gb2PM7jWOW07/dLTedtfV/RaVpCt7bWtHip6HXtyq/MtT
         ojM8CWjz26OkgHdBQmNdbcY5BK7yEmO3UQLQFdBgwpWJF5MjsdNJ44ddQwLNtGxqtopx
         LLXELZp1otLELqfJivwsM+XYmXvAewFN/kuZ7/Oz3Pp5zfGbmrCY2NHSJyJsPdtHLQuB
         4w+Epv5bHg+NTwGvjxwSuVX8PeH4dw7k/lsbDczi+R/qaPTYuUpeAp3TmrfIYqGjQ4Hh
         1G3iEQvPo1jdKpSWXe5ejFMSZyNnK54fieqJRCU4npT5T9qqd8A1BJi9MiCb7iWn8k/Z
         ryWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025158; x=1796629958;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        b=P2JF8FfEfY2f1LaeSbUJKj+YKOp22NrmqlHJcKhVD6/V/ELABtNhRQYPvVkK44qOjv
         IJ5jaTxrfVR8PUi/Ni/XQMW1hx7J+MnYHDZyQN8wYeQOL6DapbORTH4cJx9ofs62t5fg
         dWfCSzm6HHr6HfiHRp6OI1+Ce3ukyp+aG4+x1Vo4kLDMi78WR+sv+M32Wx7O9jcxXLq0
         wQ7BHSbA6U3Fk7Ji6dw+6/Vsv4FMGvEUlum8uEJTa+c+dpLPbZqi3UFlLrNduxabz5Ux
         pm65ZvuepRLPwuErKoJOCcryYwghPSGFDbx9TwLAm/tHVfrktM2+gDCijxga6Etw2PW5
         naFw==
X-Gm-Message-State: APuU4Z/JHMGjf69Gw1Eri+v8aBJLukEwKwuB/12d/ZkDyi3Iv+zHo5fC
	8FIxPhAIwFHijm+V3vd7RVwh+fVPv+f5N6W8WiYc+z4ECmUwTH1ZRRbds59tDn6m1nGHi9uV/Z3
	fZbMhWvQFqlAPwdKXJh01e/kLz6nCEng=
X-Gm-Gg: AZFdTZels6xk91hEE1EigMfcYPkEImwv3m1ipkBeA0cKYLiCV7H3WeLbTrxKkA2romB
	/LCnqrf52xw8Kvh1miLN4/L/TJY7PYdSTw1hHH9Kfewbw2rylcCjwyfmcBcvYs2H403fKCwaSmc
	WhKgTVRpeMMf2RxIjSiVWv/s+2PXYjbxRbuprfWIJvUPJG96v1VsXmr8F3RZ4tCqAJvSGuep3Lk
	12LsdNThYB9601cURLZTZIeQJwvp1e4HD0CQEsWf0379TZqA3BQoYafVv6RKRDKKOZVzmwappWR
	x/ijSzWwvkJd61iNrQaxWUianIAFZN8PXMG3YsztEFTDb3mYkqxs7vpDJUsiJynbOWajeFKdari
	kemXCwHLVkem/bMxogibAPy1h5vz65URn16cr5Y9bxrYCwhwbp0lz371+rLxudSIME535hszXVZ
	MyA7LWJPrDybuGeA==
X-Received: by 2002:a05:6820:1391:b0:71b:7e03:9d2c with SMTP id
 006d021491bc7-71b7e03a149mr12817399eaf.0.1796025158257; Sun, 29 Nov 2026
 23:52:38 -0800 (PST)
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
Date: Mon, 30 Nov 2026 15:52:05 +0800
X-Gm-Features: Aa3M54p2NHEKYQazBWmnA_KkwNgW1DI-ryF7i7xclvMvUd0Zk1yrE_israzSAFo
Message-ID: <CA+_=DuQdvpSwJSenU3RhvozevmwpPfU6R5KKzg2TKZBVOf_-wA@mail.gmail.com>
Subject: [PATCH] befs: reject empty leaf right-link cycles
To: Luis de Bethencourt <luisbg@kernel.org>, Salah Triki <salah.triki@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

befs_btree_read() walks leaf nodes through their on-disk right links
while key_sum + all_key_count <= key_no.  The only progress term is
key_sum += all_key_count.  A leaf with all_key_count == 0 contributes
nothing; if its right link is not BEFS_BT_INVAL, the loop re-reads a
node forever.  In the submitted image the second leaf has zero keys and
its right link points back at itself, so getdents64() spins in kernel
mode and never returns to userspace.


The trigger is a crafted BEFS image mounted read-only.  The PoC mounts
/dev/vda read-only, forks, opens the directory and calls getdents64().
A close control image differs only in the second leaf's right link,
which is the BEFS_BT_INVAL sentinel instead of a self link.

Reject an empty non-terminal leaf in befs_btree_read().  The
BEFS_BT_INVAL sentinel still returns BEFS_BT_END, and a root empty leaf
still returns BEFS_BT_EMPTY.  The same unvalidated-link class also
exists in the interior-node descents in befs_btree_find() and
befs_btree_seekleaf(), which follow overflow and value-array links.
Bound those descents by BEFS_BT_MAX_TRAVERSE_NODES (4096) and return
BEFS_ERR on exhaustion; a well-formed BeFS directory B+tree is far
shallower than this.

HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/poc.c
Image builder (generates both images):
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/make_image.py
QEMU runner:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/run_qemu.sh
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the probe as /init and create an initramfs:

    gcc -static -O2 -Wall -Wextra -o init poc.c
    mkdir -p rootfs/dev rootfs/proc rootfs/mnt
    cp init rootfs/init
    chmod 0755 rootfs/init
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs-befs.cpio.gz

Generate the cycle and control images:

    python3 make_image.py befs-cycle.img
    python3 make_image.py befs-control.img --control

Run the cycle image and the control image in fresh QEMU boots:

    KERNEL=build/arch/x86/boot/bzImage \
        sh run_qemu.sh befs-cycle.img cycle.log
    KERNEL=build/arch/x86/boot/bzImage \
        sh run_qemu.sh befs-control.img control.log

make_image.py deterministically generates both images; the rebuilt files
match the tested images byte-for-byte.

On the unmodified kernel the cycle image left the child in state R:
after SIGKILL the child was still running and SigPnd had bit 8 set;
utime advanced from 200 to 302 jiffies.  The control image returned
one 24-byte directory entry and exited 0.
With this patch both the cycle image and the control return the same
24-byte entry and
terminate; the patched kernel was booted twice for the cycle image and
twice for the control.


Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; the cycle and control images both terminated.

diff --git a/fs/befs/btree.c b/fs/befs/btree.c
index aa24f1dac..8e0728331 100644
--- a/fs/befs/btree.c
+++ b/fs/befs/btree.c
@@ -87,6 +87,13 @@ struct befs_btree_node {
 /* local constants */
 static const befs_off_t BEFS_BT_INVAL = 0xffffffffffffffffULL;

+/*
+ * Bound interior-node descents so a corrupt tree that encodes a cycle in
+ * its overflow/value-array links terminates.  A well-formed BeFS directory
+ * B+tree is far shallower than this.
+ */
+#define BEFS_BT_MAX_TRAVERSE_NODES 4096
+
 /* local functions */
 static int befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,
        befs_btree_super * bt_super,
@@ -249,6 +263,7 @@ befs_btree_find(struct super_block *sb, const
befs_data_stream *ds,
  befs_btree_super bt_super;
  befs_off_t node_off;
  int res;
+ unsigned int depth = 0;

  befs_debug(sb, "---> %s Key: %s", __func__, key);

@@ -276,6 +291,13 @@ befs_btree_find(struct super_block *sb, const
befs_data_stream *ds,
  }

  while (!befs_leafnode(this_node)) {
+ if (++depth > BEFS_BT_MAX_TRAVERSE_NODES) {
+ befs_error(sb, "%s: corrupt tree: node-link cycle at %llu",
+   __func__, (unsigned long long)node_off);
+ brelse(this_node->bh);
+ this_node->bh = NULL;
+ goto error_alloc;
+ }
  res = befs_find_key(sb, this_node, key, &node_off);
  /* if no key set, try the overflow node */
  if (res == BEFS_BT_OVERFLOW)
@@ -470,6 +492,20 @@ befs_btree_read(struct super_block *sb, const
befs_data_stream *ds,
  return BEFS_BT_END;
  }

+ /*
+ * An empty non-terminal leaf cannot advance key_sum; reject it
+ * rather than loop on a corrupt right-link cycle.
+ */
+ if (this_node->head.all_key_count == 0) {
+ befs_error(sb, "%s: empty non-terminal leaf at %llu",
+   __func__, (unsigned long long)node_off);
+ *keysize = 0;
+ *value = 0;
+ brelse(this_node->bh);
+ kfree(this_node);
+ return BEFS_ERR;
+ }
+
  key_sum += this_node->head.all_key_count;
  node_off = this_node->head.right;

@@ -543,6 +582,7 @@ befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,
     struct befs_btree_node *this_node,
     befs_off_t * node_off)
 {
+ unsigned int depth = 0;

  befs_debug(sb, "---> %s", __func__);

@@ -560,6 +600,14 @@ befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,

  while (!befs_leafnode(this_node)) {

+ if (++depth > BEFS_BT_MAX_TRAVERSE_NODES) {
+ befs_error(sb, "%s: corrupt tree: node-link cycle at %llu",
+   __func__, (unsigned long long)*node_off);
+ brelse(this_node->bh);
+ this_node->bh = NULL;
+ goto error;
+ }
+
  if (this_node->head.all_key_count == 0) {
  befs_debug(sb, "%s encountered "
    "an empty interior node: %llu. Using Overflow "


Thanks,

Forest Huang

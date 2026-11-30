Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021787;
	b=FqpCVA2tv84Neq+5WxcqexJuzQGOGZF46gLLilXUISpkhjKz62zQUlT7vRXYyqPRQ58k
	 u/PfSaKYBRB7BmLAMP22Z7txJWUVHZMxNN2KO49lXmwG+2msOapvV8Pf6YvpHCrj8BOPg
	 YCG5bH7xL82Ngu9+LY61hAmaKwiFZLxCbPHGEVU4AI7t2Ty2rYJQn+bimYGwJuHxHAlXf
	 vg/kvvYTDIvMw+zQTGUbVHsVwdy4ZuLylTA8TGTbwVc88jsKv5byvcRX9SgAYIO95MDUO
	 no2VgRoQ0GyzsT2DQnmkz4TF+IfuUdrB7Vf1KM+ff0uCuEML+pctL5ODlMeE9suylZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021787;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JJ2hJXxjCnRvip9JBpoToeaz8+kzdiTDBmJb6rzgAbk=;
	b=SOx464k4vPj5KrwTQQhBx5zBqyeqYgbhREdfaTTl9Nhh4z0ypdHbTrcvpvgcjkTxTyM0
	 yz2h+dHDY0GvO3p7O7rGx7UfOaiWO8KjulFrFJLnPWAnMpeeaE1QEDnNJChhey1kyItXF
	 3aCFBKPK+H1atqF6SbLx8lcbPmDCKh4fI2cBF03usYQDHieCfqe1xKVmgnAQRylxYBy3I
	 Phrq9yrZwwaREWDSmMcExP1guxAGsApbU4VqGfXXnQIE4sOhXooEMuEIr6U1cva3IK+Cl
	 hovaD80FMms6dGROrggEYDw+yuvUMEoRTVpZ8L6QGw5R00Z0PqdfI4hewJVmh+FhcXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E4IW+biH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23067606A31C;
	Mon, 30 Nov 2026 06:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23067606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E4IW+biH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=JJ
	2hJXxjCnRvip9JBpoToeaz8+kzdiTDBmJb6rzgAbk=; b=E4IW+biH9RxuDk67ET
	cNCm88OHrs3qFluknVo+PQMgiEMm7v5xgE9ddacK6eNoPl8biX7QFhqSeH58riFR
	/b/HfbMlajHH9YumSBqZWmFBSvN7O0T5Wi8d1ojYBVxjhe7Kh1Cqi8OyDHfKsndI
	RQdwlEt9fogWPM3ONLwZjP+U8=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXX5wJHg1rC+W_LQ--.8542S2;
	Mon, 30 Nov 2026 14:56:10 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: slava@dubeyko.com
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hfs: reject empty nodes in forward record traversal
Date: Mon, 30 Nov 2026 06:56:09 +0000
Message-Id: <20261130065609.2165939-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDXX5wJHg1rC+W_LQ--.8542S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WFy8Cw1UCr1rWry8Xr4Utwb_yoW7Aw4Dpr
	90k3Z5Krs0ka15Jw1vgFyjqF1fZF95J39rW34DZw47uFZIkan7ur1xK345ZF4UJF4kW3yF
	yr10v3WrWw4kXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzsjUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QqntWsNHgr8cwAA3U

Hello,

A malformed classic HFS catalog can contain an empty leaf whose `next`
link points to itself.  When `getdents64()` advances from the root
folder-thread record to that leaf, `hfs_brec_goto()` subtracts zero
records and repeats the transition indefinitely.  The task stays in
kernel context with the catalog B-tree lock held and does not exit after
`SIGKILL`.

The image mounts read-only.  The issue requires a privileged mount of an
attacker-supplied HFS image and causes a local availability denial of
service.  It does not demonstrate memory corruption, information
disclosure, or privilege escalation.

On the patched kernel, the first `getdents64()` returns the 48 bytes for
`.` and `..`; the next call returns `-EIO` promptly.  The close control,
which changes only the empty leaf's `next` field from 2 to 0, returns the
dot entries and exits normally.

A related public report discusses malformed records in the separate
HFS+ driver and its unlink/writeback path.  This reproducer is in the
classic HFS driver and the `readdir` path:
https://lkml.iu.edu/2606.3/02410.html

Tested source revision:
HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Vulnerable console output:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/a1b616ee6d82742ae58cfe2ec23405550f49e257/vulnerable-cycle-console.txt
Control console output:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/066ea9864657394d6d6e728c68ccd3315ffc088a/vulnerable-control-console.txt
Patched console output:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/948aa7bd9c9a9a4b3964bfd1fab61544b6a3f401/fixed-two-call-console.txt
Kernel config:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/664d72f164fe325e8cc97119c3d592692e9c3357/kernel-config.txt
Reproducer:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/cca14b4b603fe8b0f12e72d2819f4bc02ff7be80/poc.c
Image builder:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/b858d02dc8c97a5b324771bd134f1c0b2603b3c2/make_image.py
Init script:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/b7dd3708e4a4b753e9de8941b4b2d1ce38afd934/init
Initramfs builder:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/fb2c2fb32fac59b77f7bb3ee9c23fe0d02ebb097/build_initramfs.sh
QEMU runner:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/44e5decf5788b8e73da0fe4d01cf70f41f6289b2/run_qemu.sh
Fixed-kernel check:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/18041ca2ebe658179b5de4e97e6e0d62c4ed75d6/fixed-check.c
Patch file:
https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe16/raw/80c76dd1dea20d6ed3f8c67d2e64ec042e880535/fix.patch

The Gist also contains the fixed-kernel positive and control logs.  To
reproduce, run:

    work=$(mktemp -d /tmp/hfs-leaf.XXXXXX)
    cd "$work"
    gist_id=06dc92e4840aef9766cd82b8c644fe16
    gist_revision=e7630526685aa318b25a981ea5044014607f1521
    gist_base=https://gist.githubusercontent.com/shaos26
    gist=$gist_base/$gist_id/raw/$gist_revision
    for file in kernel-config.txt poc.c fixed-check.c make_image.py \
        init build_initramfs.sh run_qemu.sh fix.patch; do
        curl -fL "$gist/$file" -o "$file"
    done
    git clone \
        https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
    cd linux
    git checkout 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
    mkdir build
    cp ../kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage
    cd ..
    python3 make_image.py cycle.img cycle
    python3 make_image.py control.img control
    sh ./build_initramfs.sh "$PWD/rootfs" "$PWD/initramfs.cpio.gz"
    sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
        initramfs.cpio.gz cycle.img cycle.log
    sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
        initramfs.cpio.gz control.img control.log

To test the fix, run `git apply --check ../fix.patch` and `git apply
../fix.patch` from the Linux source directory, rebuild, then rerun the
cycle image.  For the second-call check, build the initramfs with
`POC_SRC="$PWD/fixed-check.c"`.

Reject an invalid record cursor before following the next leaf link:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/hfs/bfind.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index d56e47bdc517d..c0af468651674 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -211,6 +211,11 @@ int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
 		fd->record -= cnt;
 	} else {
 		while (cnt >= bnode->num_recs - fd->record) {
+			if (unlikely(fd->record >= bnode->num_recs)) {
+				res = -EIO;
+				goto out;
+			}
+
 			cnt -= bnode->num_recs - fd->record;
 			fd->record = 0;
 			idx = bnode->next;
-- 
2.34.1

Thanks,
Shawn


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592844;
	b=JnWVgWncMQqcfyO8iY/xqgCplx6dy70sTfnspEOPj4i8v77nNtyRvyfbpNaPeZOtI70x
	 7b7z5B72nkNnGqxDgv4N4D4VB2mBYbQi/iSnEsPeTj1CD2gNnNRrDJU2II01qcicJSZUv
	 8cHWGyIDtDaxTBaJ3Cu27zaSTCZ6uBWG6bl9CrwqQn2hYCkCjBwG0BPxBkW57uUJ2svGu
	 gGAjxFxIwLe6aZMdAnkELHXmm6AQnpwTsDKnNWnuEcfy1bP+6bJHf+tX1i7/tAarbaRg3
	 qkVUakko04giEeU3MAejCpjnIiiYGohFbnfcnM2AGGQ3/phx75jmfD9lIBi3FHL+YeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Dw+tTs0Y4jRpKteezNuJjqQcjI7jQFv1ENSfBydR2gs=;
	b=UxfZrZWzj65k/qwIMxbkam2k0iJQHYBt0ZTJIBmkpTWUst1LG6xji3gTVisXqCHGUv6V
	 ID9UjFEr6G79XMHHvNeBKu1HUX3+HwKQvKn49Adp2urbBfqjo0ftgj0vM8ubUUicnEGet
	 G9D3d63u614ba5aVQwXET/dgGm4/E0MWgOtYZjr2bYrCSIDIYEZIRr9b/OHPvZP4LiMBc
	 xgSsQOVUErYErrMjAdfQ3pDuP1pQUAFrkAJLROHf/xz/yCq86TSsYx+5mfn0DjeMF9DWg
	 rW8k/5HlLwTY2KVFPpKa4BlzpF8SG1xhRoohnnJSF745APkPZh0EOCeX1qar5bDDkXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Hcy6pf3A;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D9FE606A335;
	Wed, 30 Dec 2026 01:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9FE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Hcy6pf3A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=Dw+tTs0Y4j
	RpKteezNuJjqQcjI7jQFv1ENSfBydR2gs=; b=Hcy6pf3AN06u1iMwMEamrdT+xo
	R5B8Ica/fNY2RccJX775Z53UaIlJ7NiKtaaSI1t9sWsrq8ETDxYIo/8QXBNHCDYO
	zNR06k3hwjcqL2jZaxjk0kqdU75OdSPG7WtKHxAoqWNGvnzUU6rqMVVQMfMSTHEj
	RSvwK64M4SZuId3MY=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAHei44WTRrMaasAQ--.3471S2;
	Wed, 30 Dec 2026 09:07:04 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: kees@kernel.org,
	tony.luck@intel.com,
	gpiccoli@igalia.com
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] pstore/ram: refuse zones overlapping the initrd
Date: Wed, 30 Dec 2026 09:07:02 +0800
Message-ID: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgAHei44WTRrMaasAQ--.3471S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAw4kJrW7GFWUCw1kWFyDWrg_yoW5XF13pF
	ZxKw43Jr4ktFWfCw43A3W2qFySkr4rJr45XF17W34rZw15uF18ZrW2qw13WFyDX393G3WU
	tFWqqryDuFyUZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_
	GFylc2xSY4AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf
	9x07b0dbnUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREQB2sy8SiE4wAvsP

On this board the bootloader hands the kernel the initrd buffer at a
physical address it picks itself, and it cannot know about the
reservations described in the device tree: those only exist in the
kernel.  When the buffer lands inside a ramoops zone, the zone is
registered a few milliseconds later, the console zone starts writing to
it, and the initrd is destroyed before it is unpacked:
  printk: legacy console [ramoops-1] enabled
  ...
  Initramfs unpacking failed: invalid magic at start of compressed archive
The fix is to refuse to register a zone that overlaps the initrd, and to
say which one was dropped.  Patch 1 adds a helper that reports the
physical range of the initrd; patch 2 uses it in the ramoops driver.

The check can only see an overlap while the initrd still exists: the
built-in driver probes at postcore_initcall(), well before the initramfs
is unpacked, so the normal case is covered; a module loaded later gets
no protection.  If all zones overlap, the probe returns -ENODEV and
leaves ramoops disabled for this boot without changing persistent state.
Tested under QEMU (virt) with a ramoops console zone pinned over the
initrd, and on an arm64 device with a test DT placing a ramoops region
over the 64 MB initrd: without the change the initrd is corrupted and
unpacking fails; with it the overlapping zones are skipped, ramoops is
disabled for this boot, and the boot reaches userspace with no pstore
entries.

I did not Cc stable, since this requires a bootloader and a device tree
that disagree about the memory, which seems unusual outside of Qualcomm
boards.  Happy to add a Cc: stable if maintainers think it belongs there.

Qianhui Xu (2):
  init: initrd: add initrd_phys_range()
  pstore/ram: skip zones overlapping the initrd

 fs/pstore/ram.c        | 103 +++++++++++++++++++++++++++++++++++-----------
 include/linux/initrd.h |   7 +++
 init/initramfs.c       |  12 ++++++
 3 files changed, 98 insertions(+), 24 deletions(-)

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

base-commit: 8e6c3adc3a617e5bc13163945af4cbece30ee0f3
---
Prepared with AI assistance (LLM coding assistant); reviewed and edited by
the author, who takes responsibility for the content.

Changes in v2:
- 1/2: report the initrd range through struct range with an inclusive
  end, so the caller can use range_overlaps() (suggested by Guilherme).
- 2/2: build a struct range per zone and use range_overlaps() instead of
  the open-coded check; keep the comments to one line each.

Link: https://lore.kernel.org/all/20261116040049.434247-1-xiaqinghuan@mail.ustc.edu.cn/
Link: https://lore.kernel.org/all/3e4fd991-3342-a389-9d09-62b456f614a9@igalia.com/
-- 
2.53.0


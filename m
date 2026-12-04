Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362568;
	b=ugnVoroVPTwtRoACh2b0ujts3DIZFwubGtckq6BbSXNIa6ykAeNqCH39N5Txcggko4rG
	 103N9M99V7ExTjaoiOh19S/j81oViQma2OmR3NuJD5e8ubw7pJ0BBdsKy9Q7PXnZyNBHL
	 iSpuJuIQxawS/wd/22UN13qkp2C3H3IlJVhhTXvczyZ0GwqVWJN8xf5GRTF6vP8CmKEV6
	 GWG4ok9RwWg/vfsicdHZMLuwAG82mkPt49RQcJxqIME7cQPCOhuqygIn6W8k7pDbDuBAx
	 XRw5KHYHpDUUUCa0NbFVLHSCk3dp07JGpJ+JIIg2biU34XuaPfVN2RUxyNEkT8xagTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362568;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cxcZyshZNHt4GUoSlBZZGPGntgJQpMTuKMsPZTjYnRA=;
	b=JF0W6B13z/UILRKNjoe/G/u4Zgo22U0euDYNagFWlRZEJ9qpH783Y9tX5AmQiykt0CJh
	 tW2z/MFjFnfZH5iRO/hnkpD2yYSr90zy5KQ4XhmDRb8+t38mqElI7kO0rDR8hBzW5WT6/
	 6C+R0Ex02sCZB1IhKy5BVZfKZG4EXzgsKKPZpq/LOm8Bk+MncCORI9E1MARN4gojxup9Z
	 PCaBYPq+YUh5uBucRfmeWH80MzoM7m8ktuspSlKXLYQT835FYkmUOOwT/Jy8vJ3fqrFgF
	 MO8VeqtgriORc4L2YBelntqloTLjKyPVshiNYY1GaFksmUV4X3CDD+ZmKB4lIj84jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=dmGe7H3Q;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VXEs2Jyq;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BE1606A334
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 05:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BE1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=dmGe7H3Q;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VXEs2Jyq
DKIM2-Signature: i=1; m=1; t=1796362567; d=talkjune.com; mf=PGIxYXVqeHli
	NDU0Y3lmcDJ0Zmkya3B6ZHAyb3g0cWNhaXRnbmhhMzNob3hsMzdzYmtvZWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:c08QVb1eosfJzGdPmWihv6mJcblMCaizQ+FJCXcqGfkUaYHbg8sE
	g6ZykMzp02lf1Z31ZY2fge9MrRiRp/ROAYl0gFkoYP/vmRtc94QW1AfiqI0tQYDA0dZ2kDcJ
	rQFs7VOAn07ClpPgSzMhe7R9exoWZYeGwkU+6OsYn/2HrJIic8KC3VdXcmuxJoGfgm0n4H76
	l8QRCz2KABRj6rwWIqS1dzoLiJSBbql+1mnRmkIc07BML9ki1d6v9+LuSVpVzXSI683+j2Kt
	Hyy0JQMf+FaYh2v9ZdIiqFkiYr5O6g6WvzvLEN3A5Vhk+7LS99vgKWV6Dc5V5ubeuLEGTpEl
	VQ==;
Message-Instance: m=1; h=sha256:HuxuFC745PihYLcrkw6GjI3oYaGQQtxTm7pMDkwJ
	hL8=:QCy2TvylDpSaD/IobwMBAMPLsDWLCLcxx4kl4LQ+/aY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362567; x=1796967367; bh=
	cxcZyshZNHt4GUoSlBZZGPGntgJQpMTuKMsPZTjYnRA=; b=dmGe7H3QMxTrSmkjDWCH1vWSpJ5
	ijiyGpoqyL8lxbp32sX7UDLRludbndF8Su8espl6PjEIPvAbHDw921dh69wuZIWf6IsqWynNTjY
	/c2S19bPtMdEjs/p8hooamgR95QL7PS69O18NHL6d4wxHBM8MISdgv+IDJDVLb7vywrLpQQTAtd
	ZIRjWq7IKiemZSRxNMv/LovfYQ4iz15MCIqfyK7YWAXcJXx55YAhSXjbqmpHb6QW2kl6FgECR7A
	/2QjFMFB2Nlr6+KUUTniQONAhMqJCiQKRbV3HIxUxPtZvunUgDfqb8g0WOvKJpqwcVVzzZLBKfH
	6cxhiY7HT0lEVRA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362567; x=1796967367; bh=
	cxcZyshZNHt4GUoSlBZZGPGntgJQpMTuKMsPZTjYnRA=; b=VXEs2JyqrKK2Ufow6KXGNQHZaWQ
	yTD2je/mngDUg6HEXqrwJldDwrDjPndcsiqXezGyNx7zcojJH52kFfZ0+fHf0knjiJOOErkjk9o
	xe67dBYFL2AIXGdUVkFief/qF1fb81tncgAXj0hU50PsP9mlsdOVAqDNqDuvulx/bhtmHBoPeIF
	2zcJmKAkjw99RNo5NQaoSy7j5DG21BsuqT7ZuOqh97ZSSVnYLYoGd776EGbvI/+BwecIy1fo93g
	cT2vkrIjKQEgy6dyUJ3BsGnG3pTGXQDf1yR5PJG37vzfhLbhOLby6i6cV2O2LEqQFW86JtyDrOH
	4l7zup3fLZahepQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
Date: Fri, 04 Dec 2026 05:36:02 +0000
Subject: [PATCH 0/3] hfs: fix writes to b-tree nodes larger than a page
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

hfs_btree_open() accepts b-tree node sizes up to 32 KiB, and the read
side handles nodes that span several pages, but hfs_bnode_write(),
hfs_bnode_clear(), hfs_bnode_copy() and hfs_bnode_move() only use the
node's first page.  Any change to a catalog or extents tree whose nodes
are larger than PAGE_SIZE then writes past that page.

Patch 1 makes the four helpers walk the node's pages.  Patch 2 rejects
node sizes below 512 bytes, as hfsplus does.  Patch 3 adds KUnit tests
for the four helpers.

Patch 1 fixes the write helpers instead of refusing nodes larger than
512 bytes: hfs_btree_open() has accepted them since 2.6.12, and the read
and node creation paths already support them.  With patch 1 the write
helpers do too, as the hfsplus ones do.

Tested with x86_64 KASAN builds under QEMU: hfs/for-next (a2c27efbbd43)
with CONFIG_DEBUG_VM, and mainline (007722b8211f) without it.  The test
volumes were made with hformat, with the catalog tree rewritten to use
8 KiB or 32 KiB nodes.  Without the series, mkdir and rmdir on them hit
the VM_BUG_ON in memcpy_to_page() with CONFIG_DEBUG_VM.  Without
CONFIG_DEBUG_VM, the volume can't be mounted again after mkdir (8 KiB
nodes), and rmdir (32 KiB nodes) crashes init through corrupted
memory.  With the series, both work and the volume mounts again with
the expected directories.  A volume with the usual 512-byte nodes
behaves the same with and without the series.  The hfs KUnit suites
pass on UML with KASAN; without patch 1 the four new cases fail.

I have not tested on 32-bit HIGHMEM, on architectures with pages larger
than 4 KiB, or with volumes written by Mac OS, and I have not run
xfstests.  Patches 1 and 2 also apply to mainline; patch 3 needs the
KUnit setup in hfs/for-next.  I can send the test images privately.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  hfs: fix b-tree node writes past the first page
  hfs: check the b-tree node size range in hfs_btree_open()
  hfs: add KUnit tests for b-tree node operations

 fs/hfs/Makefile            |   2 +-
 fs/hfs/bnode.c             | 132 ++++++++++++++---
 fs/hfs/bnode_test.c        | 293 +++++++++++++++++++++++++++++++++++++
 fs/hfs/btree.c             |   5 +-
 include/linux/hfs_common.h |   6 +-
 5 files changed, 416 insertions(+), 22 deletions(-)
 create mode 100644 fs/hfs/bnode_test.c


base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
-- 
2.53.0



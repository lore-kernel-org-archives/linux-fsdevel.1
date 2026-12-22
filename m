Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926233;
	b=Hd8Hj9uymbYqaeqKCm4dzSUHP+gEWyT24WnYFj53aeOmicvrG1wbHTrJTXhzbe/2i7Fs
	 K/jLSse1JjIECn6iPdBsfajiyw6ICp4SMbs0PHy2OHpN2UkEAtnCtuywvc3qRYo8dz343
	 DCMOZPb7H8C0Xa6p6FQzb33/Es9QUTjE8dKGdbh2spfw84/PRirIDsxotsCdJ9TAJFoU2
	 yUZA1+YRbYExmzl8mMwp41giVbocftO0F5TZIoVVOHY3OdAREp8IxKD8DRS/NhZUjUN1d
	 +Ee9EFnvkLSN9NiCUsrLO4KHGAZf65zblVeuRsoFIW7K9SRocTc+rgdCvsxuhmDXBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926233;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6h0ezNrTSp3Cy+DdZMJTOvtH8nhlP7NuWw2/vuxgDUg=;
	b=lJMcx1RCKhfMrQtrbxNy+QyPiTh2qXtiDIbPWfiWAuH+FtThCM+8VE8bV6p+VSq7WYmA
	 LkVobfLoYgOqxPiMnhH+GC3S+uF2qqRDC5GNFtS0+3ktJ0QTpDi3tpKyc4AMg4RVF6SCn
	 ehfKCiEXHWh/7hbsa2+aXtZI7CIssy9+Dj9WwGHxs9jpee/wSZHaT6N0TD6cBI+vFMwZc
	 k/5HnxDKAxmENlIm5F+Ll0Ni4L+YuhSK+uD8lfESc76ZEovoMXSky/iAJHxVzbs5BsMW2
	 BuEEQroJUo6QDmH5sw2iLLis9/eyKZkrKjaRbZcpuyX69WtHYnzZGNe1ZsSr/YSfuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TmYQAk2q;
	arc=none smtp.remote-ip=93.77.172.66
Received: from forward102e.mail.yandex.net (forward102e.mail.yandex.net [93.77.172.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB72606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 07:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TmYQAk2q
Received: from mail-nwsmtp-smtp-production-main-59 (mail-nwsmtp-smtp-production-main-59.yp-c.yandex.net)
	by forward102e.mail.yandex.net (postfix) with ESMTPS id D8CF480170;
	Tue, 22 Dec 2026 10:57:00 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-59 with ESMTPSA id vuZo60uem4Y0-7Xq9K5qf;
	Tue, 22 Dec 2026 10:56:59 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797926220; bh=6h0ezNrTSp3Cy+DdZMJTOvtH8nhlP7NuWw2/vuxgDUg=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=TmYQAk2qaA9BtXCypaOcDGsJH1YDRX/ZOiM6dA/2THGERWC+vGq+dpueKgb4WI9pV
	 QPyr1oh4XU7RP0v8xDJwhi3jzSx9Bwqu1cG44rUN7BF682CMv4lm+/bV3zybfvAFHO
	 GaHwJ3RjxhLd6kOmz6niJlBnLc2GtrEGjBwyqEVI=
Authentication-Results: mail-nwsmtp-smtp-production-main-59; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Matthew Wilcox <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yi Liu <yi.l.liu@intel.com>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] idr: fix memory leak in ida_alloc_range()
Date: Tue, 22 Dec 2026 10:56:15 +0300
Message-ID: <20261222075615.686734-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

Local fuzzing of 6.12.120 has reported the following memory leak:

unreferenced object 0xffff888110631400 (size 128):
  comm "syz.0.17", pid 10383, jiffies 4294958067
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc f1da05aa):
    kmemleak_alloc_recursive include/linux/kmemleak.h:43 [inline]
    slab_post_alloc_hook mm/slub.c:4186 [inline]
    slab_alloc_node mm/slub.c:4231 [inline]
    __kmalloc_cache_noprof+0x16a/0x2d0 mm/slub.c:4392
    kmalloc_noprof include/linux/slab.h:916 [inline]
    kzalloc_noprof include/linux/slab.h:1151 [inline]
    ida_alloc_range+0x576/0x700 lib/idr.c:447
    hci_conn_hash_alloc_unset net/bluetooth/hci_conn.c:939 [inline]
    hci_conn_add_unset net/bluetooth/hci_conn.c:1089 [inline]
    hci_connect_acl+0x1ef/0x480 net/bluetooth/hci_conn.c:1679
    hci_connect_sco+0x43/0xc10 net/bluetooth/hci_conn.c:1741
    sco_connect net/bluetooth/sco.c:279 [inline]
    sco_sock_connect+0x308/0xfe0 net/bluetooth/sco.c:640
    __sys_connect_file net/socket.c:2054 [inline]
    __sys_connect+0x254/0x320 net/socket.c:2073
    __do_sys_connect net/socket.c:2079 [inline]
    __se_sys_connect net/socket.c:2076 [inline]
    __x64_sys_connect+0x7a/0x90 net/socket.c:2076
    do_syscall_x64 arch/x86/entry/common.c:47 [inline]
    do_syscall_64+0xbe/0x1a0 arch/x86/entry/common.c:78
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

This leak occurs when kmem_cache_alloc_lru() called from xas_alloc()
returns NULL. Propagating this error to ida_alloc_range(), call to
'xas_nomem(&xas, gfp)' returns true and retrying causes an allocation
of a new bitmap, blindly overwriting an existing one. Fix this leak
by just reusing the latter during retry.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 lib/idr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/idr.c b/lib/idr.c
index 69bee5369670..e0af0d4dfd4a 100644
--- a/lib/idr.c
+++ b/lib/idr.c
@@ -456,6 +456,7 @@ int ida_alloc_range(struct ida *ida, unsigned int min, unsigned int max,
 	if (xas_nomem(&xas, gfp)) {
 		xas.xa_index = min / IDA_BITMAP_BITS;
 		bit = min % IDA_BITMAP_BITS;
+		alloc = bitmap;
 		goto retry;
 	}
 	if (bitmap != alloc)
-- 
2.56.1


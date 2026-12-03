Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315902;
	b=BYnvvGhTCr8ckyIhDrwg3LG4szNzCYCGGKpiY06JLuOVVNG2n309huh3a5+o4xCNLwFY
	 i8pED9RFJ10auWLAtsjkd/QrGtfB8D0e4MaLJDauIZXOY1LcSTmwVM4NJS2JWvelx1QR+
	 84EXKlQasA8w5vaPz6KSkhMj6aKRIFwotqfMTwC+Wzuyuf/vqe+O0plI4V3VDHWo5YfF1
	 7M8kmuum3b6qo2u8GGokjYm7iqVgiTyI578ZpZdbrqRfFj6L1WnZefdYwulETH6WzWvqi
	 yVzGgJgoMDCRFUlshKlRXnSeF/P6cfgIWBCKu5mvdRN1e2+ZFIsN3AWTqBvXIFmdXFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315902;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e81Z7dJM9PovW/JgZOtPey6iJ1Vu6E9Na9GQejH2wtg=;
	b=IuQC/C03Z3C7e8RPDTBC6KK3h9ADlzM1/uStHl3ejpQUij9qAmVgYklzlIeXEq09c57F
	 iTZX+mTPitL0dv0rcF+SLVOKZ4jDwEv6QZLvTYN2GWkXG5iVf9TeX/6E+n1ZleboBetGx
	 wrCCjLPFt9QUHLGbAWMLupWLljExgFffRz3v+NPcliLqKtE85Nc0ScnVXPK7uYRHbtXr4
	 i9u5hv4jNpnWHgkKJf2VAAC8HInOBJbtd2qGT4F7amFTb0q1qr7M11p/hbnzuUImW41zw
	 shIbseR/L58LI3JWLEH2sMPLRIoGx5ZRHCUOa1UtVgZgnChB35jUUsXWwtM9c9mR0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="KacDOa/0";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=r4TkZZsB;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707B6606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 16:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KacDOa/0;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=r4TkZZsB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796315894;
	bh=3nFN4aa9I2NN5SCW9YbGisHFMAjqox1xUad5T9kRaC0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KacDOa/06EKtpJyjSA0TFyoMOZk9YX9IHaHeKU1uLJnvMzlICrxB+p1jvZLDdtbQD
	 YxTlV/jhASQa2x2amE22+3MqS/3sZedBRNKRXyo0S5Ewldz27rWY/9XLCxy8Qw1R90
	 CIk2gNDoWDIz+yD1M98pWF8XFnEX/hSTqwMWeKNvON9nzpHBHWPzvfgWLEX+dHOfHv
	 q6T13Qv01j6Pyy/CdgVjrq3JUNHt3VKfecVVE0LYM/mEnQZh+CrK12ORcbLnYD40Dw
	 t+n3dYPk2d4JWFfhI6GfG3+zWePdPhAJxD1WrHzp4GpNzdVq8h7IxBDi0pUBWalTUt
	 b1J+iXN85q4KA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id Kd3pEvT9SjOzsS+FZbdLQQ
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:38:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796315894; bh=3nFN4aa9I2NN5SCW9YbGisHFMAjqox1xUad5T9kRaC0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=r4TkZZsBTwrxJijspfQOjNIdlFaKfhy/Q2ZtsJnRIoe8kucR/VxzxLJLK7dA68SXr
	 ILz3gsDUgBvR76EIaKKFuYv+zIA196rJSaA2/0ysUJvf6fO73o6GwTh6ciLUCj9fK5
	 CL1/8UJql99ipImhNlCTUI9gG/f+8yIniH06RB5J7LDS9MEXZrL1nHYrVzzfuKC23B
	 hDvfoMhVJpgqUFVkVl9W/PPXfMR8+eb450sWnhoFDis2/yZC0dYmwo7Tnw1YhdR7ts
	 wRHQpYIBMROtkERpMGjmZgUWkg2uGR2HigtCFN0+ma+s8SslQqbxrU0TmKRkHVpu5/
	 878IQRvLuLiHg==
X-Session-ID: 87Y6CLDST2mqMMYo7GnyBw
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqY/KoMlFqJZ+Hmqaxtq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 87Y6CLDST2mqMMYo7GnyBw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:38:13 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH] splice: clamp an over-reported sendmsg result in splice_to_socket()
Date: Fri,  4 Dec 2026 01:38:13 +0900
Message-ID: <179607207060.562302.2730435649142138817@skku.edu>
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

splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
bytes from the pipe and then releases pipe buffers for as many bytes as
sock_sendmsg() reports. A packet socket with a TX ring sends the frames
of its ring instead of the iterator and returns their size, which can
be more than it was given. The loop then walks past the buffers it
handed over and releases an empty pipe buffer:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

Commit 2d956723e82c ("fs/splice: clamp an over-reported write_iter
result") does the same for iter_file_splice_write(). Clamp the result
to the bytes that were passed to sock_sendmsg().

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces as any user, in
its own user and network namespace: a packet socket with a TX ring
(PACKET_TX_RING, frames queued in the ring) gets a one-byte splice()
from a pipe. packet_sendmsg() sends the ring's frames and returns their
size (write() of one byte to such a socket returns 128 as well), and
splice_to_socket() releases pipe buffers past the one it handed over.
With the patch the splice returns 1 and nothing crashes. The reproducer
is available on request.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN);
the patch is against mainline.

 fs/splice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/splice.c b/fs/splice.c
index 5397ded643a7..968a98fca238 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -811,6 +811,7 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
+		ret = min_t(ssize_t, ret, len - remain);
 
 		spliced += ret;
 		len -= ret;
-- 
2.43.0


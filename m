Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067659;
	b=KjVGOP+lPyYhVqd3wuIGetIQd3oLHg0sOtQhRscevN2IocBLBeV4tfV041vX3O80TWhc
	 KwYybXdo+wv42lRUYxh923fJEedWZzKBP+Vv4RT4zww+tt3DK/oVmetF9H1NTzB11zL9i
	 q6o2a/Ro3SSyAW0fz8T5L7a6FAsKsWYqCNG15YUr1oh6rY4oscKrKWLLst4nm/zpQpgY/
	 SvHeTZO9kPtx3sZ8zoYH2szxi0g4y3L8OOa15C3jt4o+I3R4h/ojCDR4JMI7Aku2p1GXO
	 2XUQPsZVZcx5M4RPhL5tk4KqzJIXR+sFo0bLbW4n+U+dr1MX/ObDvxTURT7uiMJNoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067659;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rCQ68ZhvTZhM1h59BTmkbp+liXoxA8h9L6aHnZ4hncA=;
	b=KS1F7WwKAFbn6OZp/HWvrLUqYqokMDe9QSwZQ/RYOSEOD2QOQ07XgTt6wKRlPVHYHuPU
	 CUYy3K7Wy0AWu7kow+soO0eyujweyzaFnX5Dk3TsHRIXErIMUL7kR3EPwlL8pFGOAxH0I
	 gDF/9jPc5qaFrSf0Y77l95kauJfRi+w/uApwy6f6CfIEvKQKY1eBD8orrCBp6fyVigQhH
	 6lCsjUagQDcJp4wYP2R/4ZSPM9BfRflgKxwVyZqZWyyhtKg+YJHi/iemMraZ17CzoqgvW
	 cgyDiT8XL4lQpinloIRq5OtTBX2S540hlHgEtBCbMIRh+WiOBrWT3ELClcJs0+xRNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Z+zfz2y7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Ro006tng;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65810606A327
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 09:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65810606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Z+zfz2y7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Ro006tng
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067656;
	bh=SeacoeewpomNSNEY7d5deOBEwzdjSfxMf42uNrvnsLQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Z+zfz2y7CV7gwat28ydP2akPbKg7tiUC+ylaxrY7doK7pN2M4dw35qk7glPDvvGWu
	 IzuNwz92uLw6wCXEPstm6d52hgUG1KrweW2hCViGYNPj7jto9CbhiLA3BjRK9saDjQ
	 IqvCWKANBl/+rE79UGPigoWeqUpA9iT4nkPtN8MoZqA0ZUlwMBvCLLKoJr67qO3qxH
	 1Jz+CIo+GFWJUQv5ojVZFq4cWEO7WdiGF4hnX8P+3MNtiK0/c2f2rxqEK6gQ7Q2v31
	 6yUKghO+ebFuQnkMO7d9vwGC6JHLtv7XNBVhBjuPN2qCqCtNflWIafzP3FHhx38J0e
	 np1q1kZydkY2w==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id VYECDvD+Q7GEyt98c++7ow
  for <linux-fsdevel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:27:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067656; bh=SeacoeewpomNSNEY7d5deOBEwzdjSfxMf42uNrvnsLQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Ro006tngRvcDlbOLQUkUYzGQsAmmeOvIBK6Yj0aLtfMKj0RaLR0ZUYVkg09ZHHDJ8
	 +0kxuUmvjWeHDAkIZ5lDhuey7LD0eLq+q0T9XT3ZyWb/DfWftpN3hanBfTC+VOBI5/
	 8DfXrpn1vm47QoM7zRD4JVR72eXf8zpODjdf1AU1nSw2qEXFpDp9KSIR6qmf5IIUQV
	 ZnoRLzrJUo1TVJ0CCjWyOP2w0S5yg/gw/bZIO5ImTco4zdhITUzhkk6p4vWfHcIELT
	 l2XXt8nDkDyD00gIBfeS50YNdFubbd8X6xGLor43u4XnbOVk+4KLxmOb7/YBS7x+CK
	 hkfzq3Pq7ufzg==
X-Session-ID: Jdtq-kjZQLiEGYqtMnytGg
X-Works-Send-Opt: wdnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAudjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqbqKAblFqJZ+Hm9FxU9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id Jdtq-kjZQLiEGYqtMnytGg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:27:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	David Howells <dhowells@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Cheng Yongkang <teel4res@gmail.com>,
	netdev@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH net] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
Date: Sat, 12 Dec 2026 18:27:35 +0900
Message-ID: <179703552431.3535708.10498891985402384778@skku.edu>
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

With a TX ring, packet_sendmsg() hands the message to tpacket_snd(),
which sends the frames queued in the ring instead of msg->msg_iter and
returns the number of ring bytes it sent. That can be more than
msg_data_left(msg).

splice() to such a socket goes through splice_to_socket(), which passes
pipe pages to sock_sendmsg() with MSG_SPLICE_PAGES and then releases
pipe buffers for as many bytes as sendmsg() reports. Splicing one byte
to a socket with two 64-byte frames queued in its ring returns 128, and
the loop releases an empty pipe buffer past the one it handed over:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS, so only in-kernel
callers such as splice_to_socket() can set it, and the ring path never
uses the pages they pass. Reject it with -EOPNOTSUPP. The non-ring
packet_snd() path is unchanged.

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Suggested-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This follows Willem's review of the vfs patch that clamps the
sendmsg() result in splice_to_socket():

  https://lore.kernel.org/all/179607207060.562302.2730435649142138817@skku.edu/
  https://lore.kernel.org/all/willemb.ef87710a3fc0@google.com/

That clamp stays as defense in depth. Replacing it with a WARN_ONCE()
in splice_to_socket(), as iter_file_splice_write() has, is left for
after both patches have landed.

The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces as any user, in its
own user and network namespace: a one-byte splice() from a pipe to a
packet socket with frames queued in its TX ring. With the patch the
splice fails with EOPNOTSUPP and nothing crashes; write() to such a
socket still sends the ring, a splice to a packet socket without a ring
still goes through packet_snd(), and psock_tpacket passes. The
reproducer is available on request.

Tested on net 035e85510185 (with KASAN, without the vfs clamp); the
patch is against net.

 net/packet/af_packet.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index c93a7ff7bd89..77b2a7700c13 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2799,6 +2799,9 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 	int hard_header_len, hlen, tlen, copylen = 0;
 	long timeo;
 
+	if (msg->msg_flags & MSG_SPLICE_PAGES)
+		return -EOPNOTSUPP;
+
 	mutex_lock(&po->pg_vec_lock);
 
 	/* packet_sendmsg() check on tx_ring.pg_vec was lockless,

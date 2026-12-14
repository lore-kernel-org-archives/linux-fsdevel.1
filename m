Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277104;
	b=T/WkM70s9ExyAICLvs4uGRYxQGRBEjm5voRP6q+7wDGsUuZ3rApkau8JWi3ed+kQViMk
	 oUs5+Zcm656uVnw/OCI7SVp0NHSAost8tWjVVuStnx3lWkHHM9Iu7uXZA3lHtorcwNlnz
	 4vhj6C0O7Xt8/I5QMXsjedf94a4iMfpiKS5PLFwpBVNbtF7TMEahHMJz9YyfX3sCe2QhW
	 uE3EluWAiyA4EiL1qNMjZPYNxr5G1MPAdhbTBIcrC0JIpYcTD3IK6PYAicOeMzNHtczzK
	 j6EFfmtSLA7SJwc+4bMvef88fheGza20KHqyzq6Nz8EK+zScCpoZ++nyDFnTEL4Wn8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277104;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=gETQ4LZBVaIvxKXZAvkWhrEdlKpR6o8MI/ILiWPeoLo=;
	b=beLCXgLQkqQQ15ZJxvbMA6rAF/RaTBU98ihwi03KPvVe+4vRNB7/oywRHYSoB81OsaNC
	 4ZprwhUsTtFPIoHYUD/C9ZgfZsAcemrN2QWwuYiqbJHfbJjH9YYrL9lpLOjdIts4NXyyc
	 FBMbu2X85DshYL0X+njlkvxev2gvZhrhMj+iZk24WOoRX8MaJOEOMwhzccv1iwdEi9D6R
	 WyYALiSlTyhroc6RE9BRruIQT0JzEnjltgrjOGkbft18LRl3zJ6QPHia5RCKqL4xzf+bp
	 +R/ilYYMcVcjgsltAfnYzjNhMbx3wML9AFBEoxfMfWlJeexXNq9RVXvO49S2PhH62qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=O1vIpuZw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kOKHK5y1;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFBD606A680
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFBD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=O1vIpuZw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kOKHK5y1
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 86EB81380367
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277103;
	 x=1797280703; bh=gETQ4LZBVaIvxKXZAvkWhrEdlKpR6o8MI/ILiWPeoLo=; b=
	O1vIpuZwfG1+u5/mDA8MLwrWD4+d8krQaKeR71h2mIuPKS3UFO7MBDk+6Docxv8M
	ixF/NMarbviVJiWr8zzg0V/5O8SKsXvv4f3pvQZgiNZv622CRoxnJ/78B1IiFh2Q
	Es1wjLTOqP7gIXf06JNKEnOylyBs6vPevpdBPBU8FWAX1+T9piY7IlaS74UjfOrn
	TN4j6/oxfFVWhasV2ludjz+/tf5BEK6DhOBJV61DvrOG9DO02VTTOUG3/1H3qoS5
	MavxrNR037u9cdqdEuARfceG3TyUEibyNCViJk1d3mHPjD2udJun65UUaHYcXCvP
	cPcmmnoSrlgkCx6jm5G3zQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277103; x=
	1797280703; bh=gETQ4LZBVaIvxKXZAvkWhrEdlKpR6o8MI/ILiWPeoLo=; b=k
	OKHK5y1pLSe/NzBIYiGD3JLgWH6Dv4FNQlT5U49pKL9DAc+KX9NRopNW9AUPN7/7
	xzZtmzu+Y4Xl4tInEnkIXwasnDDBacFhhoFrkT9KV1/Bg3vFNHC7Q/a3GEkOjcxp
	8XiSv1ZLVNgqofYdvrfo5e55tU4I1oNNQf8mxUCnfBe3DGf2VPZSlbxsJfS0iSEw
	668MhYAAGQFGhInRaq9Ir77vi+wPbGsmkVc4km6FYq4Tkfr3WdW7zAk+xL0YCAn8
	9YouxVTx1SoGdpS0RcSYxLhJowgfhBOEdjKJGit1GgjeKKPQf1oyWygImA0/bayi
	kdjwlxkJpMtknOtEK+ZYQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277103; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:AoAyuk3cFsX4Mq3zx1rYSYvuAVm0KGeT4Tz5vDCoAsKuJ1C
	aJ2bjr5gvJBWnbKzFDqyoHJ6c12p1Jm1w6pxxQ+mIlrwf0S1Fw4GBpPnc/ufreBU
	ec1fuGLl42xJWqGSjdH2n0dilqgV8tH2+KV9HlMJrqguBWgPGMFSn4Gf6cr3jxA6
	gmvEMNqbk/FwJtKxbaJ1RXNbeKQXyEk7+NFEKqdUoVIW4bkP5EiZZYU2fegaDiWm
	uDHuVA9n9xfkJyIoUCUPXppAPSImi9kxpXICubGNmgeP17yeB9GLipM0S7DyvOCL
	brDLp7sxSHuN+5HUICXDxyq95n6B10aCg8ipMdw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:63+0trSYuYXWgQrCVje7gg9q5EwlH0NDkN8HtgdqQUE=:FF9Kgpojqs5Zgq4/pMh1M2H4Y8jVY9tvdH3VRI4g3lE=;
X-ME-Sender: <xms:r0Ugaxgq78pAZojWKuinL73IM9KWJL1x_0rdyZdbXD7wl3pzZwd6Gg>
    <xme:r0Ugaw1QVcF64xJgswtSHBybTmBvL4vb73iuFY1l7BR44LJAb8Q5y9P31XLhXeP-x
    8JTAyei7_OZdhNS0IZ8SWvoNg1iVKBypfIykdiViVVgX-02AX0pisiB>
X-ME-Proxy-Cause: dmFkZTGd2Om1hDZgGRG4pKS75JQxEu6irOOEX+SfmNUcrVsyTDMmW7Lzu6k8u7C53jDWgh
    8x+R7OeH91UyE3g41f4qVDs0pVF03h9arolLd2HuwWWA7epOixosS+sIq6EWQo0Jae0z9W
    x8gXVcXClFFwJpBfEL9wgBuHdJWrk08eAip3zpQSVThqkAlUyWr23zmkrETAWlY/3gZ+hG
    nuXliPj6XJpQMA9gw9gbMRrSzMUgOYhRIvm/4udi4RKAfWRI2LeCRrAxK4Q+hOPK1Idtv3
    K4HynEuUXt/EsEiC1/D0zEMzpyPD3DhvYtuEs3BW43q/ywOGQ/HoRtXF1Ayx8+B+/jemos
    qHo5QrLSt2FebTDDzJT3FmHLobRAjhLRp9gjnlUittU6rOZz93taXqzBJzgtllLczjaVBt
    yWIuRHpar0Kvy+dAQcKWlbyarK7NrydHYUG1IAfbiR40PZs62pLfcqIyZANVMUEc2VZQwt
    lZ7VfFUcKEQM1vk2zO6FiWD0g3sE7vh83zv3LruM/QnrKSKUAxg5pULycsMrnqb/8athiy
    VyIxTyVCyIT2EOOqTzpFof8ylah/y4ejrN6bXQRDk2Dvp+q00rrvr/EPP41X/jsBkHTqwd
    vxmkKkHJBUA+AJsoPKGgBFicckpo9jHb83b5UslOH14cG0RLnYLbc+pRquqQ
X-ME-Proxy: <xmx:r0UgawGxQTbXSdTf883sMM7or5iKZ4lZuvxNunm8x5zrXypvXrNX9w>
    <xmx:r0Uga-p4XvSzPBRqoJMYiLbtKBX6402En1qkuyjBoxfLDBUe1sNeow>
    <xmx:r0Uga2OvYa0BOzj8D4VcBJBafPEAiSpZVre8JGmNZfYLZ97p9W6tzw>
    <xmx:r0Uga-qB-_x8ZU6KLEonrlhisw2G0SGI1icRsX1Z1l5_KnGavG8s5w>
    <xmx:r0UgazuIRqdF2ctgCYtvlrPldUddrpqi9ylRZWlXNHKHv5R-L-kdiovy>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 310B1B6006E; Mon, 14 Dec 2026 14:38:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AB-iJVyrODcZ
Date: Mon, 14 Dec 2026 14:38:02 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <edumazet@kernel.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-ofd-seals-v1-9-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 09/13] net: add F_OFD_SEAL_SOCKOPT
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Every task that has a socket can change its options for all others.  For
example, it can bind it to a device, or attach a filter and lock it.

Add F_OFD_SEAL_SOCKOPT, which makes setsockopt() fail with EPERM.  Control
data and MSG_DONTROUTE are options for a single message, so sending those
fails as well, except for SCM_RIGHTS and SCM_CREDENTIALS.  So does changing
the owner of the socket, since routing rules can depend on it.

SO_DEVMEM_DONTNEED still works, because it only gives back memory.  The
sockets that accept() returns don't get the seal, since whoever accepts a
connection also sets it up.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/ofd_seals.c                 |  3 ++-
 include/uapi/linux/ofd_seals.h |  2 ++
 net/socket.c                   | 49 +++++++++++++++++++++++++++++++---
 3 files changed, 50 insertions(+), 4 deletions(-)

diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 25f1ffc125c3e..48ef58dd4cf3f 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -28,7 +28,8 @@
 				 F_OFD_SEAL_SEAL)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_SEAL | F_OFD_SEAL_BENEATH)
-#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR | \
+				 F_OFD_SEAL_SOCKOPT)
 
 static unsigned int ofd_seals_known(const struct file *file)
 {
diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seals.h
index 9f2e45444aba2..50f3c818b6edd 100644
--- a/include/uapi/linux/ofd_seals.h
+++ b/include/uapi/linux/ofd_seals.h
@@ -24,6 +24,8 @@
 #define F_OFD_SEAL_IOCTL	0x0008
 /* a socket cannot be bound, connected or made to listen */
 #define F_OFD_SEAL_ADDR		0x0010
+/* the options of a socket cannot be changed */
+#define F_OFD_SEAL_SOCKOPT	0x0020
 /* no fchmod(), fchown(), fsetxattr() and the like */
 #define F_OFD_SEAL_META		0x0040
 /* no more seals can be added */
diff --git a/net/socket.c b/net/socket.c
index ce15f75497498..b64e4ec026b97 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -682,11 +682,19 @@ static bool sock_sealed(const struct socket *sock, unsigned int seals)
 static int sockfs_setattr(const struct mnt_idmap *idmap,
 			  struct dentry *dentry, struct iattr *iattr)
 {
-	int err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	struct socket *sock = SOCKET_I(d_inode(dentry));
+	int err;
 
-	if (!err && (iattr->ia_valid & ATTR_UID)) {
-		struct socket *sock = SOCKET_I(d_inode(dentry));
+	/*
+	 * sk_uid is as good as SO_MARK for routing rules.  The inode lock keeps
+	 * __sock_release() from clearing sock->sk and then sock->file.
+	 */
+	if ((iattr->ia_valid & ATTR_UID) && sock->sk &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
 
+	err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	if (!err && (iattr->ia_valid & ATTR_UID)) {
 		if (sock->sk) {
 			/* Paired with READ_ONCE() in sk_uid() */
 			WRITE_ONCE(sock->sk->sk_uid, iattr->ia_uid);
@@ -827,6 +835,11 @@ static int __sock_sendmsg(struct socket *sock, struct msghdr *msg)
 	    sock_sealed(sock, F_OFD_SEAL_ADDR))
 		return -EPERM;
 
+	/* MSG_DONTROUTE is SO_DONTROUTE for one message. */
+	if ((msg->msg_flags & MSG_DONTROUTE) &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
+
 	err = security_socket_sendmsg(sock, msg, msg_data_left(msg));
 
 	return err ?: sock_sendmsg_nosec(sock, msg);
@@ -2406,6 +2419,11 @@ int do_sock_setsockopt(struct socket *sock, bool compat, int level,
 	if (optlen < 0)
 		return -EINVAL;
 
+	/* SO_DEVMEM_DONTNEED only returns what a receive took. */
+	if (sock_sealed(sock, F_OFD_SEAL_SOCKOPT) &&
+	    !(level == SOL_SOCKET && optname == SO_DEVMEM_DONTNEED))
+		return -EPERM;
+
 	err = security_socket_setsockopt(sock, level, optname);
 	if (err)
 		goto out_put;
@@ -2693,6 +2711,26 @@ static int copy_msghdr_from_user(struct msghdr *kmsg,
 	return err < 0 ? err : 0;
 }
 
+/*
+ * Control data is mostly options for one message, so F_OFD_SEAL_SOCKOPT only
+ * allows what is passed on to the peer.
+ */
+static int sock_sealed_cmsg(struct msghdr *msg)
+{
+	struct cmsghdr *cmsg;
+
+	for_each_cmsghdr(cmsg, msg) {
+		if (!CMSG_OK(msg, cmsg))
+			return -EINVAL;
+		if (cmsg->cmsg_level == SOL_SOCKET &&
+		    (cmsg->cmsg_type == SCM_RIGHTS ||
+		     cmsg->cmsg_type == SCM_CREDENTIALS))
+			continue;
+		return -EPERM;
+	}
+	return 0;
+}
+
 static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 			   unsigned int flags, struct used_address *used_address,
 			   unsigned int allowed_msghdr_flags)
@@ -2732,6 +2770,11 @@ static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 		msg_sys->msg_control = ctl_buf;
 		msg_sys->msg_control_is_user = false;
 	}
+	if (ctl_len && sock_sealed(sock, F_OFD_SEAL_SOCKOPT)) {
+		err = sock_sealed_cmsg(msg_sys);
+		if (err)
+			goto out_freectl;
+	}
 	flags &= ~MSG_INTERNAL_SENDMSG_FLAGS;
 	msg_sys->msg_flags = flags;
 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277096;
	b=EpwW3hnXGJf19gX/sskwGbSPoDGUzi1VhCX8TtOVfeD08WutiHLPPpkzaGVnpaAgUyiz
	 gX8aR8twCoUA5F9iRe8omglzpTGuwXK2hqK4zse4yaeGMciP2Q8ulwDpdStxLbI8lYjNy
	 9nIWfsZxEuUk0R5LKxYs6POXkGDsGvXMb6QtrNXjw6Z7T1yrW6w9Pvw/3XXH6x/d6AL0B
	 Y3U8OFtCr9TopR0Qsc+UhXjco4Kil4XLWkrRuQSQhmIcCVXh0l4wymVtAvECepxgEwpee
	 QcCQdNYQUEhM7WMsaCsElUcvYGSL+1R7qNheFPVx0YScOy/4vlMZq85bs2S9JKB76lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=;
	b=0sL4R+vMgpllAp66pMo3YhiiFkabKlj5OylYGtGqltn68ZesHpqaKkEqNrNg2A5lB4SV
	 lGKBjWytLu9kMVOSdeEeGAJBU/5ESuSSdZx/bMoIinrCIPJQ/LqUJGY18rphVRH7cCAKL
	 B1fdN9NgXZH/aMqkndeHOruk4G1E6D/B2b3mJ3RVYIR0omiQhNPZBGyIKbrpxCeMXLMDf
	 GTU2+STBCTLh35Z9Za24H1VZX9/jjcGmXDT+UIJ0gLvdC2kZ+/eSQbPl7qCywm/g9IhTO
	 ZPQt3f2bUh60bdpx6Ynl9TRKLfxYr8DUD85CziOHG7Sp+4JS7aEF58DEMyZrDjV7nLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="K57f9xD/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3jVPeO2o;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C32A606A697
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C32A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=K57f9xD/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3jVPeO2o
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 96607138033A
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:14 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:38:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797277093;
	 x=1797280693; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=
	K57f9xD/1u7aMtB2tZ9WeMgGGz3ZslGhTJW6cKxbv/DPARZQCkxt2xqoNTecyEkh
	L132ZIBb6m6Mq2s6/buf9m1c+SRNXykH86dnWf+FRR3IknNgSLgSwhKJN5/6gffV
	IiKYPm7wDOz55W9KUARELR4EkFszzuRk8scUoqLPQG20+eyyM/Wv3OgAehN13HLY
	leXtADGSJd547XCC96RYjus3wbDAsPDWJ2VPits5lZI79RYiH1BCm258tSGL0DPK
	k4AO9JhZrbQYfIYS2scOJsxkYeuVlPSEUOwjmTfw0VqDrsW1D6E3jiEu2Hi5UAmn
	VstFhxjZayiKavx3V9NlPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797277093; x=
	1797280693; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=3
	jVPeO2oedO0jkculsJiEjwLBqgJUq8XxuWfD0jyN/SNQGLi+90BLjeFVh71/OlVo
	NwzMNIHjxlEBts6wPFmx7c9fDY6l2yPnYyfyhN2BtgmdrK3TDDV73s6Uiw+I5TqD
	fve0GKHWPco7PwL5GhkERReH2gnZlFwmb0X/5LhkSNIAIzBOAgi8h6wkGt5rdWzm
	XaN1R7TFvwdophMSYT3c3J7etPM6yH9SPiU8G64NKuT5XR5iX/qzCQ2zvsZaWY85
	I3S8t4vthPgGZhP0yKxMvqgGhpH0Qxm73kPEJ3fGYcjchnO1QsYsuX8ctL0acyHn
	Pgvhs1AqcAN1GcxIOdnKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277093; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:R4DFBult6IM9c/VR3J0RN0aUJDGbYMDYS/mhFAGRque+1Sh
	2dEk8JHgIDXinT8j/UuqH2/DDnzfDD3pGNLAeTR9OCjDnOS6twClcBgGMnCSHlpE
	qGQH6hU/O8vJsFhfCd4xarbV15cpHdevjPWodzEIwfrWcKU5UX4VazFE4AvkBInP
	M4bJlgzXm9k4OmodsmhpHuEupfUNs7rbLwgQx4+EPQNn9dTBl42NWwBAdo4v42uL
	Ans0Vzx6P1J1Q0mnS1kwV4pf6cAvfl2yiurukmNqoBQ7thx7XtfTJbjyxM0Z9VK+
	b37uo0b9uU2figxlAt67TCtH9Ak9OdM+HSzJAEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GknhLkPBVMspnjm8mZ8JTaHQA+8p/OjbfJqRufP+O8Q=:xPO/BDFt42Kbqe3FycrCKTV30LtSoTVhZcWN6lHw+fc=;
X-ME-Sender: <xms:pUUgaztUM_ma4NbiyPbeHzpfb-cNxGXa347jCJbrHz702BPfvXKwGw>
    <xme:pUUga_SyeuSfBDASxw_6kC1Sou1vTe8sz3eveXOcifaHEd9cV-VLMC8XBLsv197rK
    jzCLovRYoMoefAC2fTX4heJHDkPawS63mvu7sB2kSxErk51B8L6XZ4yFQ>
X-ME-Proxy-Cause: dmFkZTE70UNQ5CRTgmhBIpSp+OVcSdKA1dR6IvbUalCOiCyAeDeJAhrxB8fdm4B+y4eY7S
    JeU561+6H1I93ZXmwM5GRTKASg8EZqyiqJWWzlLhf7QA8zmQCVvY0P9r3M5KfkX0NrTo10
    kxXxcJUFpw81bmMQQqhogSxfQMAhN5hYK6Tm2z/Wk/jbUdkDeVxIIw3BJF7mWFSzgtGgX0
    fHIZxhtUFoCBGxZ2776z3NrlvXSDeI7xhl9wbU+ohqLlELta3R/sFA5Uv936d3OtBsJhTY
    HG/WEAk7dF5sAzwKv1P9Woq1zVMWa6DJm0bgja5C8Dq0hRQzI80IchDC6eIgs/pNzEVcZ3
    GJsNiyC+RXyjkpK0pV4X2kyILku6hLcmFYYIJZwOEAJt7mRfs8eVszXZP9Cp1K6rbvLR98
    MglVuCXVuO4/t9/V1imH5auJpGTQqiTwQP2yfPXlC8zMIWbQZ3fRg+oOk/Bjjy1VgE3mVp
    RX2xp47uj1z6Jn+i/bNkjjGWwz+sLmQMRHji79w33qwuKttV56cjA6B0WEKX6Zep9QBNzj
    zjPYGgrY8xCNNa81WcldfklnytQ1SUefA8MHot5s01e+cBG3qsDrHw6b67q2L8Fh++Xcri
    beNA3Mkk/Mp39BPKWJEtnoNMxwNNvFAkL8yj3tPLhL+X+NtOwV4FD7tez8vA
X-ME-Proxy: <xmx:pUUgawwLrtmYgbwE7j9YPdP1QjlyAHKP6x4svpg1pVXvd7L3j25QvA>
    <xmx:pUUga5mxim58WHLj_ANV1INiZpnzpZDQAJuqI4hnBl3Ab7kZ2Lq4LA>
    <xmx:pUUga-YLd3BvP11iqIkKmkhtxwqiCkb1DBWusBFdL6GVoxDrnrMhYg>
    <xmx:pUUga7GX9SBPXoZCt8Khx46XiDUrOrhs2ODihemKj5fCvVP1IyA8Tg>
    <xmx:pUUga86T-KQX9O_zdorJsvH3ayJpclDvhKhSjV1LG0PlA4kg3pxPZ3da>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A2C84B6006E; Mon, 14 Dec 2026 14:38:13 -0500 (EST)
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
Date: Mon, 14 Dec 2026 14:37:53 -0500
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
Message-Id: <20261214-b4-ofd-seals-v1-6-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 06/13] fs: take mount_lock in path_is_under() only if needed
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

path_is_under() takes mount_lock so that it can walk up from the mount of
the first path to the one of the second.  If they're the same, there's
nothing to walk, and is_subdir() doesn't need the lock.

This is for F_OFD_SEAL_BENEATH, which makes every lookup that starts at a
sealed directory call path_is_under(), like RESOLVE_BENEATH does.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/namespace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 07a5e47ff1675..aa51ee0e68618 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5015,6 +5015,10 @@ bool is_path_reachable(struct mount *mnt, struct dentry *dentry,
 
 bool path_is_under(const struct path *path1, const struct path *path2)
 {
+	/* mount_lock is only for going up to the parent mounts */
+	if (path1->mnt == path2->mnt)
+		return is_subdir(path1->dentry, path2->dentry);
+
 	guard(mount_locked_reader)();
 	return is_path_reachable(real_mount(path1->mnt), path1->dentry, path2);
 }


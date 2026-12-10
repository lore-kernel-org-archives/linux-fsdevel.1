Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941710;
	b=k8oDfnDRV+8ysh6r0FcyckmG5NBun7YdD1ViBjtXjw1b8d4zNvvPAIg7rKLZpeEcJuGW
	 lhQV0Ya/IT4A7lUhArfRSkWNPUvdHW+7GXD43YepbFOIADqRqj3t3VdK0EJbTZV781G2x
	 4/SPvupPIkrkiMT5hrpKwTqiG0OPeFDTSx9Ip2Aot3MT5E2xdR4xPRB4NkNOwuXvk3vMv
	 T4gN1TQVkW21UGkG9yq+c83g3msEvDcekvKv+StQ4Zu1y2fQrXwtXqYqLTBFZWlbTTduc
	 OZlzx4s8pzFXj/v7k6+D7trqOZqc89pN3UbDf321ADZO9l/rXkdoC/Y3D5zSQt+waBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941710;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/Q+LNAtQLc/+3DV9AVF5522uwf1LzxkmoFJ4pmFJXrk=;
	b=Ok/jzAQlWbpFN94CjF+4YdIDSdBI6D9jXKlJk4Dp7+3l8WzjPEdZ2XAyRRrFASvML/jp
	 Pec1AJZRTaYHFWqR8wfzDb1aT5pmq4lXr8Agt7iD83pv3uRJ36SY5TOYdOwoDH0mHwY1u
	 yxVUbybNsWd/l5YpRYTu2ih4ZzhTswBU931NAw1wfQ2WbGEnU4ax8nAX38kyoZPS1o3D8
	 S9p5+4FSF3D3EvZWTDEyEMgCL7oQFgDX42Dc/3C3HRCWrSmId9wmiQrJMPPpKZXaPgnuc
	 /P6J/6Yw0S2EyHnCd87SjtDvqQxMSlcY5PQ3hh3T8Axc2gIbm5kLBRJ5YWLwEg67P2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b="P8Ld/3dh";
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05204606A329;
	Thu, 10 Dec 2026 22:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05204606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=P8Ld/3dh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796941700;
	bh=neJ8pOvNpxQVw1dO1gdgDovNcFTSnB0e+Pcy2rt9eX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=P8Ld/3dhEm30zpcvP+17vowgQdt2wjE3Vq8EbC6dyIxNnsyXtEdIWnSeLJyRoaTgc
	 S/88XVZPBHJvR1fdpLjRK4OFw876g5cX+pVYDRuLVY4eeZh8dHaSBJWKULMzpXkaoW
	 D8BKyMbz4Ws3ERkYQ5tUUOm3c1vXaRzvnTDTFvnY=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Thu, 10 Dec 2026 23:28:14 +0100
Subject: [PATCH 1/2] pidfs: Move the struct pidfd_info assertion to the
 toplevel
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-pidfd_info-assert-v1-1-ec2389ca24a2@weissschuh.net>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
In-Reply-To: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Emanuele Rocca <emanuele.rocca@arm.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796941700; l=1218;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=neJ8pOvNpxQVw1dO1gdgDovNcFTSnB0e+Pcy2rt9eX8=;
 b=OJyZUlwXPxn4NnjvzcZd9x/xqnFqNf/el5YkIH7o1rzCr81T/6t1SXcW5CE7mU/qXptm3e4GK
 8KID3IThaaqAdCEKx1IKP20mxTRs5j7PChsNOu/6erp4pK2ykzzNcaY
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

More similar assertions are about the be added. Having them all in the
middle of the function between the variable declarations and logic makes
the code harder to read.

Move the assertion out of the function as a static_assert().

static_assert() also provides better diagnostics.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 fs/pidfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index 8729452293a7..e2896dceef75 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -368,6 +368,8 @@ static bool pidfs_task_owns_pid(struct task_struct *task, struct pid *pid)
 	return pid_task(pid, PIDTYPE_PID) == task;
 }
 
+static_assert(sizeof(struct pidfd_info) == PIDFD_INFO_SIZE_VER3);
+
 static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct pidfd_info __user *uinfo = (struct pidfd_info __user *)arg;
@@ -380,8 +382,6 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 	const struct cred *c;
 	__u64 mask;
 
-	BUILD_BUG_ON(sizeof(struct pidfd_info) != PIDFD_INFO_SIZE_VER3);
-
 	if (!uinfo)
 		return -EINVAL;
 	if (usize < PIDFD_INFO_SIZE_VER0)

-- 
2.56.1


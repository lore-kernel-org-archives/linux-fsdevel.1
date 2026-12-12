Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078431;
	b=thcjnfmXfypYpAZjNDAOdBwUjRiWWBhkyejG0UjzwQUTjXwwCqSpBIDy0ishLAaJRImG
	 gsj6R+gRozMfdGYF2YDswqinrKJpITqjqFjCUE8dDc9Ds2JumcBowlNo93of/ZAGMRR8u
	 IwSSIIV1ZBtDHhWqm0MEd8ct845ugPUqJ9LFfDj8mz1mRBBhc3/x3DYhJglzZ9/k9w24n
	 GAbMxtc+PwMq0IS31umpgjtbbfvNP2m0+W900/EBW4ojckIZnl7EYhfd7KFDFjzFsXRO5
	 5xi2HZUlZ948fTuutPC3budKFJr7RzJdSetZ0v587L5Bu0S6rl4FBwz6DsojIpcezuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=e6HBAS7KOIgumzL0dRt00rLxaGt3uIBeMAHvov9ghJA=;
	b=oz8WvXJMpA0e3DZCmCbpeN+1EswHrsnysQ2VD2Q6I4dYUT/eP6O6PVi9RZCmq01RcN7r
	 pFHfgZQkmH1KqZW+6Am7Vuh4icAdiIJLHR3zyskGEQAB6vTfUExAhKKr7cYmEUqxlqIGe
	 lXDO67Q2Le204Co6PfrqJFacI3fImIhyrz8znttDg6buavqIkQs6Aqw8VLg+qREnRkAqx
	 5UpixKWItJWztUApxGxPU9yiuW7W1V7BDYyBkR51W3ilwuICK1DEekW5rJQRxbBLdKQB5
	 tmuA0MGN9+Y92JCXMIlheEPGKiDetq7zDo2G6cjXvs0Lmlmfqm61IaHQ6HOqOPjpe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efooUyDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA6C606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 12:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efooUyDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE20F1F00936;
	Sat, 12 Dec 2026 12:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078430;
	bh=e6HBAS7KOIgumzL0dRt00rLxaGt3uIBeMAHvov9ghJA=;
	h=From:To:Cc:Subject:Date;
	b=efooUyDMFvx/3U/xOC3vbkdQL4J+PKtGVLgp9kOSOgoiHr3WAM4e2bk8lespuOxF9
	 JoTdixY4A2PdYlghk/nooAjRncJEvAnW3XXvXYr4SP0Tt5q2TqWnVzH24dscjSD58P
	 e4rdZZuST2PEKt+12f92YJUE7jLZYBF9KA2tyy7wzH73ft/5xYffN3eparha8t8SI3
	 TDHflSO5UEU4Sk7DiIGly0juBD235aXsQeIOYmKSFAN3aSNcGfFl71BV22AG2U8oxL
	 EUPskGWiP/SeinHjmpuIOOqOKIfTzKpKrQPgKWfWJ7kuIrJm9QjLYGO4SirZb1rEDG
	 ARU8NFO79vEyA==
From: Thorsten Blum <blum@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Rob Herring <robh@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] init: fix early boot crash with bare initrd/initrdmem params
Date: Sat, 12 Dec 2026 13:27:04 +0100
Message-ID: <20261212122703.283531-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1013; i=blum@kernel.org; h=from:subject; bh=TWI+u7krwqZ+lU6kMJWjAHIqh4m8KKBgOuMq+vWReEA=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmyttO1SiZe/9Xza9srJpknoj1NDvrffn/KTJL+IsAxg +X704VJHaUsDGJcDLJiiiwPZv2Y4VtaU7nJJGInzBxWJpAhDFycAjCRKXqMDJOrOjk433tsWjg7 6G3YNvmG1g2dbeuYdjzolcnjmMijPJHhf2ZBfKkHa+6smTEZp85rMGS3hLNNW2JxsEPx6lr/qq6 jLAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

When a bare initrd or initrdmem parameter is specified on the kernel
command line without the '=' separator, early parameter parsing passes
NULL to the corresponding handler, which forwards it to memparse() and
can crash the system during early boot.

Reject a NULL argument in early_initrdmem() by returning -EINVAL so
early parameter parsing reports the malformed option instead.

Fixes: 229c55ccb487 ("arch: Move initrd= parsing into do_mounts_initrd.c")
Cc: stable@vger.kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 init/do_mounts_initrd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/init/do_mounts_initrd.c b/init/do_mounts_initrd.c
index 892e69ab41c4..8493ef7e13ff 100644
--- a/init/do_mounts_initrd.c
+++ b/init/do_mounts_initrd.c
@@ -28,6 +28,9 @@ static int __init early_initrdmem(char *p)
 	unsigned long size;
 	char *endp;
 
+	if (!p)
+		return -EINVAL;
+
 	start = memparse(p, &endp);
 	if (*endp == ',') {
 		size = memparse(endp + 1, NULL);
